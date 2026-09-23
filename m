From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.canmatrix: fix version
Date: Wed, 23 Sep 2026 08:48:45 +0000
Message-ID: <566119.patch.670388d45632@nixpkgs.nixlore.dev>
In-Reply-To: <566119@nixpkgs.nixlore.dev>
References: <566119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566119/commits/670388d45632b246ee0ae476492130343ab7a866
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/canmatrix/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/canmatrix/default.nix b/pkgs/development/python-modules/canmatrix/default.nix
index b52d7ceb7afb..daa6c7e09514 100644
--- a/pkgs/development/python-modules/canmatrix/default.nix
+++ b/pkgs/development/python-modules/canmatrix/default.nix
@@ -28,6 +28,12 @@ buildPythonPackage rec {
     hash = "sha256-PfegsFha7ernSqnMeaDoLf1jLx1CiOoiYi34dESEgBY=";
   };
 
+  postPatch = ''
+    # Allows to skip versioneer and use the version from nixpkgs instead
+    substituteInPlace setup.py \
+      --replace-fail 'version = versioneer.get_version(),' 'version = "${version}",'
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [
