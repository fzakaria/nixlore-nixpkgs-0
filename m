From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/48] python3Packages.calver: enable structuredAttrs, use finalAttrs
Date: Mon, 27 Jul 2026 10:42:54 +0000
Message-ID: <546248.patch.1871be570a64@nixpkgs.nixlore.dev>
In-Reply-To: <546248@nixpkgs.nixlore.dev>
References: <546248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546248/commits/1871be570a64e7533d85ff243af73b03a5107b46
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/calver/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/calver/default.nix b/pkgs/development/python-modules/calver/default.nix
index 46a47d3c4cbd..e9b4cd52cf11 100644
--- a/pkgs/development/python-modules/calver/default.nix
+++ b/pkgs/development/python-modules/calver/default.nix
@@ -8,7 +8,7 @@
 }:
 
 let
-  self = buildPythonPackage rec {
+  self = buildPythonPackage (finalAttrs: {
     pname = "calver";
     version = "2025.10.20";
     pyproject = true;
@@ -16,13 +16,13 @@ let
     src = fetchFromGitHub {
       owner = "di";
       repo = "calver";
-      tag = version;
+      tag = finalAttrs.version;
       hash = "sha256-8CfPQ4uMgKDqMMgutLdsjn/MaAVBJQAp1KqUfxzNMQw=";
     };
 
     postPatch = ''
       substituteInPlace setup.py \
-        --replace "version=calver_version(True)" 'version="${version}"'
+        --replace "version=calver_version(True)" 'version="${finalAttrs.version}"'
     '';
 
     build-system = [ setuptools ];
@@ -38,13 +38,15 @@ let
 
     passthru.tests.calver = self.overridePythonAttrs { doCheck = true; };
 
+    __structuredAttrs = true;
+
     meta = {
-      changelog = "https://github.com/di/calver/releases/tag/${src.tag}";
+      changelog = "https://github.com/di/calver/releases/tag/${finalAttrs.src.tag}";
       description = "Setuptools extension for CalVer package versions";
       homepage = "https://github.com/di/calver";
       license = lib.licenses.asl20;
       maintainers = with lib.maintainers; [ dotlambda ];
     };
-  };
+  });
 in
 self
