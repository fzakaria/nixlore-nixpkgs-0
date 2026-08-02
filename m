From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.amcrest: patch version
Date: Sun, 02 Aug 2026 21:27:54 +0000
Message-ID: <548577.patch.39b834a63392@nixpkgs.nixlore.dev>
In-Reply-To: <548577@nixpkgs.nixlore.dev>
References: <548577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548577/commits/39b834a63392d94e67429a9be0b7e393677270d9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/amcrest/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/amcrest/default.nix b/pkgs/development/python-modules/amcrest/default.nix
index 5144a6b07adf..6da95950eef4 100644
--- a/pkgs/development/python-modules/amcrest/default.nix
+++ b/pkgs/development/python-modules/amcrest/default.nix
@@ -35,6 +35,11 @@ buildPythonPackage rec {
     })
   ];
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail 'version="1.9.10",' 'version="${version}",'
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [
