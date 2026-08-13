From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] system-sendmail: rewrite as binary wrapper
Date: Thu, 13 Aug 2026 01:08:25 +0000
Message-ID: <552078.patch.278a58785cd8@nixpkgs.nixlore.dev>
In-Reply-To: <552078@nixpkgs.nixlore.dev>
References: <552078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552078/commits/278a58785cd800d6b13f608ca6b76db432151682
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mail/system-sendmail/default.nix | 33 +++++-----------
 pkgs/servers/mail/system-sendmail/sendmail.c  | 38 +++++++++++++++++++
 2 files changed, 48 insertions(+), 23 deletions(-)
 create mode 100644 pkgs/servers/mail/system-sendmail/sendmail.c

diff --git a/pkgs/servers/mail/system-sendmail/default.nix b/pkgs/servers/mail/system-sendmail/default.nix
index b4c0fdefa780..9efdb99b0156 100644
--- a/pkgs/servers/mail/system-sendmail/default.nix
+++ b/pkgs/servers/mail/system-sendmail/default.nix
@@ -1,39 +1,26 @@
 {
   lib,
   stdenv,
-  writeText,
-  runtimeShell,
 }:
 
-let
-  script = writeText "script" ''
-    #!${runtimeShell}
-
-    if command -v sendmail > /dev/null 2>&1 && [ "$(command -v sendmail)" != "{{MYPATH}}" ]; then
-      exec sendmail "$@"
-    elif [ -x /run/wrappers/bin/sendmail ]; then
-      exec /run/wrappers/bin/sendmail "$@"
-    elif [ -x /run/current-system/sw/bin/sendmail ]; then
-      exec /run/current-system/sw/bin/sendmail "$@"
-    else
-      echo "Unable to find system sendmail." >&2
-      exit 1
-    fi
-  '';
-in
 stdenv.mkDerivation {
   pname = "system-sendmail";
   version = "1.0";
 
-  src = script;
+  src = ./sendmail.c;
 
   dontUnpack = true;
-  dontInstall = true;
 
   buildPhase = ''
-    mkdir -p $out/bin
-    < $src sed "s#{{MYPATH}}#$out/bin/sendmail#" > $out/bin/sendmail
-    chmod +x $out/bin/sendmail
+    runHook preBuild
+    $CC -O2 -Wall -Wextra -DPATH_SELF="\"$out/bin/sendmail\"" -o sendmail "$src"
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 sendmail $out/bin/sendmail
+    runHook postInstall
   '';
 
   meta = {
diff --git a/pkgs/servers/mail/system-sendmail/sendmail.c b/pkgs/servers/mail/system-sendmail/sendmail.c
new file mode 100644
index 000000000000..6a9cab813aad
--- /dev/null
+++ b/pkgs/servers/mail/system-sendmail/sendmail.c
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
