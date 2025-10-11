From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pyinstaller-versionfile: fix build
Date: Sat, 11 Oct 2025 22:22:31 +0000
Message-ID: <451156.patch.c98e04fffc47@nixpkgs.nixlore.dev>
In-Reply-To: <451156@nixpkgs.nixlore.dev>
References: <451156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451156/commits/c98e04fffc4702cfaf90415b8592fcdaa10e7692
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyinstaller-versionfile/default.nix        | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/pyinstaller-versionfile/default.nix b/pkgs/development/python-modules/pyinstaller-versionfile/default.nix
index 2962ea7b3004..295894446e06 100644
--- a/pkgs/development/python-modules/pyinstaller-versionfile/default.nix
+++ b/pkgs/development/python-modules/pyinstaller-versionfile/default.nix
@@ -20,6 +20,10 @@ buildPythonPackage rec {
     hash = "sha256-UNrXP5strO6LIkIM3etBo1+Vm+1lR5wF0VfKtZYRoYc=";
   };
 
+  preBuild = ''
+    touch requirements.txt
+  '';
+
   propagatedBuildInputs = [
     packaging
     jinja2
