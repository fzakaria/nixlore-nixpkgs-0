From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] system-sendmail: move to `pkgs/by-name`
Date: Thu, 13 Aug 2026 01:08:27 +0000
Message-ID: <552078.patch.c3e200440288@nixpkgs.nixlore.dev>
In-Reply-To: <552078@nixpkgs.nixlore.dev>
References: <552078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552078/commits/c3e2004402883e462a4e915cd393f18510c0bda8
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/system-sendmail/package.nix   | 37 ++++++++++++++++++
 pkgs/by-name/sy/system-sendmail/sendmail.c    | 38 +++++++++++++++++++
 pkgs/servers/mail/system-sendmail/default.nix | 36 ------------------
 pkgs/servers/mail/system-sendmail/sendmail.c  | 38 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 75 insertions(+), 76 deletions(-)
 create mode 100644 pkgs/by-name/sy/system-sendmail/package.nix
 create mode 100644 pkgs/by-name/sy/system-sendmail/sendmail.c
 delete mode 100644 pkgs/servers/mail/system-sendmail/default.nix
 delete mode 100644 pkgs/servers/mail/system-sendmail/sendmail.c

diff --git a/pkgs/by-name/sy/system-sendmail/package.nix b/pkgs/by-name/sy/system-sendmail/package.nix
new file mode 100644
index 000000000000..04c71112f0e5
--- /dev/null
+++ b/pkgs/by-name/sy/system-sendmail/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenv,
+}:
+
+stdenv.mkDerivation {
+  pname = "system-sendmail";
+  version = "1.0";
+
+  src = ./sendmail.c;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  dontUnpack = true;
+
+  buildPhase = ''
+    runHook preBuild
+    $CC -O2 -Wall -Wextra -DPATH_SELF="\"$out/bin/sendmail\"" -o sendmail "$src"
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 sendmail $out/bin/sendmail
+    runHook postInstall
+  '';
+
+  meta = {
+    description = ''
+      A sendmail wrapper that calls the system sendmail. Do not install as system-wide sendmail!
+    '';
+    platforms = lib.platforms.unix;
+    priority = 10;
+    mainProgram = "sendmail";
+  };
+}
diff --git a/pkgs/by-name/sy/system-sendmail/sendmail.c b/pkgs/by-name/sy/system-sendmail/sendmail.c
new file mode 100644
index 000000000000..6a9cab813aad
--- /dev/null
+++ b/pkgs/by-name/sy/system-sendmail/sendmail.c
@@ -0,0 +1,38 @@
+#include <errno.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <unistd.h>
+
+static int try_exec(const char *path, char **argv) {
+  execv(path, argv);
+
+  if (errno == ENOENT || errno == EACCES || errno == ENOTDIR)
+    return 1;
+
+  perror(path);
+  exit(1);
+}
+
+int main(int, char **argv) {
+  argv[0] = "sendmail";
+
+  char *path = getenv("PATH");
+  char *path_copy = path ? strdup(path) : NULL;
+  for (char *dir = path_copy ? strtok(path_copy, ":") : NULL; dir; dir = strtok(NULL, ":")) {
+    char *candidate;
+    if (asprintf(&candidate, "%s/sendmail", dir) >= 0) {
+      if (strcmp(candidate, PATH_SELF) != 0) {
+        try_exec(candidate, argv);
+      }
+      free(candidate);
+    }
+  }
+  free(path_copy);
+
+  try_exec("/run/wrappers/bin/sendmail", argv);
+  try_exec("/run/current-system/sw/bin/sendmail", argv);
+
+  fprintf(stderr, "Unable to find system sendmail.\n");
+  return 1;
+}
diff --git a/pkgs/servers/mail/system-sendmail/default.nix b/pkgs/servers/mail/system-sendmail/default.nix
deleted file mode 100644
index e1ed10e5690b..000000000000
--- a/pkgs/servers/mail/system-sendmail/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  stdenv,
-}:
-
-stdenv.mkDerivation {
-  pname = "system-sendmail";
-  version = "1.0";
-
-  src = ./sendmail.c;
-
-  strictDeps = true;
-  __structuredAttrs = true;
-
-  dontUnpack = true;
-
-  buildPhase = ''
-    runHook preBuild
-    $CC -O2 -Wall -Wextra -DPATH_SELF="\"$out/bin/sendmail\"" -o sendmail "$src"
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    install -Dm755 sendmail $out/bin/sendmail
-    runHook postInstall
-  '';
-
-  meta = {
-    description = ''
-      A sendmail wrapper that calls the system sendmail. Do not install as system-wide sendmail!
-    '';
-    platforms = lib.platforms.unix;
-    mainProgram = "sendmail";
-  };
-}
diff --git a/pkgs/servers/mail/system-sendmail/sendmail.c b/pkgs/servers/mail/system-sendmail/sendmail.c
deleted file mode 100644
index 6a9cab813aad..000000000000
--- a/pkgs/servers/mail/system-sendmail/sendmail.c
+++ /dev/null
@@ -1,38 +0,0 @@
-#include <errno.h>
-#include <stdio.h>
-#include <stdlib.h>
-#include <string.h>
-#include <unistd.h>
-
-static int try_exec(const char *path, char **argv) {
-  execv(path, argv);
-
-  if (errno == ENOENT || errno == EACCES || errno == ENOTDIR)
-    return 1;
-
-  perror(path);
-  exit(1);
-}
-
-int main(int, char **argv) {
-  argv[0] = "sendmail";
-
-  char *path = getenv("PATH");
-  char *path_copy = path ? strdup(path) : NULL;
-  for (char *dir = path_copy ? strtok(path_copy, ":") : NULL; dir; dir = strtok(NULL, ":")) {
-    char *candidate;
-    if (asprintf(&candidate, "%s/sendmail", dir) >= 0) {
-      if (strcmp(candidate, PATH_SELF) != 0) {
-        try_exec(candidate, argv);
-      }
-      free(candidate);
-    }
-  }
-  free(path_copy);
-
-  try_exec("/run/wrappers/bin/sendmail", argv);
-  try_exec("/run/current-system/sw/bin/sendmail", argv);
-
-  fprintf(stderr, "Unable to find system sendmail.\n");
-  return 1;
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 622370599400..08a7368dac6f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7453,8 +7453,6 @@ with pkgs;
     modules = [ ];
   };
 
-  system-sendmail = lowPrio (callPackage ../servers/mail/system-sendmail { });
-
   # PulseAudio daemons
 
   pulseaudioFull = pulseaudio.override {
