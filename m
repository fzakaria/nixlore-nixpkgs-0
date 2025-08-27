From: "Petr Zahradnik" <junior@zahradnik.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stig: 0.12.10a0 -> 0.13.0a0, relax dependencies
Date: Wed, 27 Aug 2025 19:53:49 +0000
Message-ID: <437643.patch.ba1cc1073096@nixpkgs.nixlore.dev>
In-Reply-To: <437643@nixpkgs.nixlore.dev>
References: <437643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437643/commits/ba1cc1073096aa5c6f7608312689b70f9d90e85b
X-GitHub-Login: petrzjunior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stig/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/st/stig/package.nix b/pkgs/by-name/st/stig/package.nix
index 1f82c837e928..20e70e1c253e 100644
--- a/pkgs/by-name/st/stig/package.nix
+++ b/pkgs/by-name/st/stig/package.nix
@@ -10,14 +10,14 @@ python3Packages.buildPythonApplication rec {
   pname = "stig";
   # This project has a different concept for pre release / alpha,
   # Read the project's README for details: https://github.com/rndusr/stig#stig
-  version = "0.12.10a0";
+  version = "0.13.0a0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rndusr";
     repo = "stig";
     rev = "v${version}";
-    sha256 = "sha256-lSFI4/DxWl17KFgLXZ7c5nW/e5IUGN7s8Gm6wTM5ZWg=";
+    hash = "sha256-X7V6NpHJBRj8A1Z37XNPEvFfwIFPtqWaBm8hzkA8g6o=";
   };
 
   build-system = with python3Packages; [
@@ -35,6 +35,11 @@ python3Packages.buildPythonApplication rec {
     setproctitle
   ];
 
+  pythonRelaxDeps = [
+    # relax urwidtrees==1.0.3
+    "urwidtrees"
+  ];
+
   # According to the upstream author,
   # stig no longer has working tests
   # since asynctest (former test dependency) got abandoned.
@@ -47,10 +52,10 @@ python3Packages.buildPythonApplication rec {
     version = "stig version ${version}";
   };
 
-  meta = with lib; {
+  meta = {
     description = "TUI and CLI for the BitTorrent client Transmission";
     homepage = "https://github.com/rndusr/stig";
-    license = licenses.gpl3Plus;
+    license = lib.licenses.gpl3Plus;
     maintainers = [ ];
   };
 }
