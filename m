From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/38] pdd: migrate to by-name
Date: Mon, 15 Jun 2026 15:02:18 +0000
Message-ID: <531983.patch.24f4fe666e4b@nixpkgs.nixlore.dev>
In-Reply-To: <531983@nixpkgs.nixlore.dev>
References: <531983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531983/commits/24f4fe666e4b33b1220a0e89491fae67482c1dca
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdd/package.nix | 48 +++++++++++++++++++++++++++++++++
 pkgs/tools/misc/pdd/default.nix | 48 ---------------------------------
 pkgs/top-level/all-packages.nix |  2 --
 3 files changed, 48 insertions(+), 50 deletions(-)
 create mode 100644 pkgs/by-name/pd/pdd/package.nix
 delete mode 100644 pkgs/tools/misc/pdd/default.nix

diff --git a/pkgs/by-name/pd/pdd/package.nix b/pkgs/by-name/pd/pdd/package.nix
new file mode 100644
index 000000000000..41dbd38ece0d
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
+  dependencies = with python3Packages; [ python-dateutil ];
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
index 41dbd38ece0d..000000000000
--- a/pkgs/tools/misc/pdd/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchFromGitHub,
-}:
-
-python3Packages.buildPythonApplication rec {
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
-  dependencies = with python3Packages; [ python-dateutil ];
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
index 471d85487f24..6977bf140a6a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2870,8 +2870,6 @@ with pkgs;
     polkitSupport = true;
   };
 
-  pdd = callPackage ../tools/misc/pdd { };
-
   pdfminer = with python3Packages; toPythonApplication pdfminer-six;
 
   pdfium-binaries-v8 = pdfium-binaries.override { withV8 = true; };
