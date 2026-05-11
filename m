From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/43] pdd: migrate to by-name
Date: Mon, 11 May 2026 22:15:44 +0000
Message-ID: <519173.patch.1e4f7fd127f1@nixpkgs.nixlore.dev>
In-Reply-To: <519173@nixpkgs.nixlore.dev>
References: <519173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519173/commits/1e4f7fd127f1c6a24dc187c560efd80d21ebc335
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdd/package.nix | 48 ++++++++++++++++++++++++++++++++
 pkgs/tools/misc/pdd/default.nix | 49 ---------------------------------
 pkgs/top-level/all-packages.nix |  2 --
 3 files changed, 48 insertions(+), 51 deletions(-)
 create mode 100644 pkgs/by-name/pd/pdd/package.nix
 delete mode 100644 pkgs/tools/misc/pdd/default.nix

diff --git a/pkgs/by-name/pd/pdd/package.nix b/pkgs/by-name/pd/pdd/package.nix
new file mode 100644
index 000000000000..9e5a164c1e5e
--- /dev/null
+++ b/pkgs/by-name/pd/pdd/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "pdd";
+  version = "1.7";
+  pyproject = false;
+
+  src = fetchFromGitHub {
+    owner = "jarun";
+    repo = "pdd";
+    tag = "v${version}";
+    hash = "sha256-jQCjqQxvJU2oYLSWpFriJIfD0EbqBx59AvRX77pX0Cg=";
+  };
+
+  postPatch = ''
+    patchShebangs auto-completion/zsh/zsh_completion.py
+  '';
+
+  preInstall = ''
+    mkdir -p $out/share/bash-completion/compilations
+    mkdir -p $out/share/zsh/site-functions
+    mkdir -p $out/share/fish/vendor_completions.d
+  '';
+
+  dependencies = [ python3Packages.python-dateutil ];
+
+  installFlags = [ "PREFIX=$(out)" ];
+
+  meta = {
+    homepage = "https://github.com/jarun/pdd";
+    description = "Tiny date, time diff calculator";
+    longDescription = ''
+      There are times you want to check how old you are (in years, months, days)
+      or how long you need to wait for the next flash sale or the number of days
+      left of your notice period in your current job. pdd (Python3 Date Diff) is
+      a small cmdline utility to calculate date and time difference. If no
+      program arguments are specified it shows the current date, time and
+      timezone.
+    '';
+    maintainers = [ ];
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "pdd";
+  };
+}
diff --git a/pkgs/tools/misc/pdd/default.nix b/pkgs/tools/misc/pdd/default.nix
deleted file mode 100644
index 433d28c19b0b..000000000000
--- a/pkgs/tools/misc/pdd/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchFromGitHub,
-  python-dateutil,
-}:
-
-buildPythonApplication rec {
-  pname = "pdd";
-  version = "1.7";
-  pyproject = false;
-
-  src = fetchFromGitHub {
-    owner = "jarun";
-    repo = "pdd";
-    tag = "v${version}";
-    hash = "sha256-jQCjqQxvJU2oYLSWpFriJIfD0EbqBx59AvRX77pX0Cg=";
-  };
-
-  postPatch = ''
-    patchShebangs auto-completion/zsh/zsh_completion.py
-  '';
-
-  preInstall = ''
-    mkdir -p $out/share/bash-completion/compilations
-    mkdir -p $out/share/zsh/site-functions
-    mkdir -p $out/share/fish/vendor_completions.d
-  '';
-
-  dependencies = [ python-dateutil ];
-
-  installFlags = [ "PREFIX=$(out)" ];
-
-  meta = {
-    homepage = "https://github.com/jarun/pdd";
-    description = "Tiny date, time diff calculator";
-    longDescription = ''
-      There are times you want to check how old you are (in years, months, days)
-      or how long you need to wait for the next flash sale or the number of days
-      left of your notice period in your current job. pdd (Python3 Date Diff) is
-      a small cmdline utility to calculate date and time difference. If no
-      program arguments are specified it shows the current date, time and
-      timezone.
-    '';
-    maintainers = [ ];
-    license = lib.licenses.gpl3Plus;
-    mainProgram = "pdd";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2716f6651ae2..f0038f621af2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3034,8 +3034,6 @@ with pkgs;
     polkitSupport = true;
   };
 
-  pdd = python3Packages.callPackage ../tools/misc/pdd { };
-
   pdfminer = with python3Packages; toPythonApplication pdfminer-six;
 
   pdfium-binaries-v8 = pdfium-binaries.override { withV8 = true; };
