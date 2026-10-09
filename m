From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pynetbox: migrate to finalAttrs
Date: Fri, 09 Oct 2026 18:55:42 +0000
Message-ID: <572215.patch.41e9b700b408@nixpkgs.nixlore.dev>
In-Reply-To: <572215@nixpkgs.nixlore.dev>
References: <572215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572215/commits/41e9b700b408651178dc359036e7747824cf4d98
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pynetbox/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pynetbox/default.nix b/pkgs/development/python-modules/pynetbox/default.nix
index 28fb695e0eb0..db3f142d3044 100644
--- a/pkgs/development/python-modules/pynetbox/default.nix
+++ b/pkgs/development/python-modules/pynetbox/default.nix
@@ -10,7 +10,7 @@
   pyyaml,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pynetbox";
   version = "7.9.0";
   pyproject = true;
@@ -18,7 +18,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "netbox-community";
     repo = "pynetbox";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-4wE6s43MqPxCApvHQ1dl/SH2WgResUOXzc+BlVGsB8A=";
   };
 
@@ -45,10 +45,10 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://github.com/netbox-community/pynetbox/releases/tag/v${version}";
+    changelog = "https://github.com/netbox-community/pynetbox/releases/tag/${finalAttrs.src.tag}";
     description = "API client library for Netbox";
     homepage = "https://github.com/netbox-community/pynetbox";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ hexa ];
   };
-}
+})
