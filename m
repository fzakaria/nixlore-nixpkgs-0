From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.roma: rec -> finalAttrs + changelog
Date: Mon, 09 Feb 2026 08:35:43 +0000
Message-ID: <488648.patch.3378dd818095@nixpkgs.nixlore.dev>
In-Reply-To: <488648@nixpkgs.nixlore.dev>
References: <488648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488648/commits/3378dd818095bac4e2b4fc312d7d78731f5255ec
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/roma/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/roma/default.nix b/pkgs/development/python-modules/roma/default.nix
index 3fba0a54bdbc..b3e65d0ace21 100644
--- a/pkgs/development/python-modules/roma/default.nix
+++ b/pkgs/development/python-modules/roma/default.nix
@@ -8,7 +8,7 @@
   torch,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "roma";
   version = "1.5.5";
   pyproject = true;
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "naver";
     repo = "roma";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-0R8p8pQxLQqK7MTbk9J5lFtA13XJth76Glemkfj9X/E=";
   };
 
@@ -38,9 +38,10 @@ buildPythonPackage rec {
   ];
 
   meta = {
+    changelog = "https://naver.github.io/roma/#changelog";
     description = "Lightweight library to deal with 3D rotations in PyTorch";
     homepage = "https://github.com/naver/roma";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ nim65s ];
   };
-}
+})
