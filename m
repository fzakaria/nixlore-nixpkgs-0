From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.entrance-with-router-features: fix build
Date: Sat, 07 Nov 2026 20:59:18 +0000
Message-ID: <584687.patch.b69f4695315e@nixpkgs.nixlore.dev>
In-Reply-To: <584687@nixpkgs.nixlore.dev>
References: <584687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584687/commits/b69f4695315e4dc05076bf0f48c1a890f2930d72
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/entrance/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/entrance/default.nix b/pkgs/development/python-modules/entrance/default.nix
index 4d29a6dd6048..78d7ef1f0cc5 100644
--- a/pkgs/development/python-modules/entrance/default.nix
+++ b/pkgs/development/python-modules/entrance/default.nix
@@ -20,9 +20,7 @@ let
   opts =
     if routerFeatures then
       {
-        prePatch = ''
-          substituteInPlace ./setup.py --replace-fail "extra_deps = []" "extra_deps = router_feature_deps"
-        '';
+        prePatch = "";
         extraBuildInputs = [
           janus
           ncclient
