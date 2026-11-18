From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.onvif-python: migrate to pythonRelaxBuildSystemHook
Date: Wed, 18 Nov 2026 19:52:06 +0000
Message-ID: <590048.patch.635586d791aa@nixpkgs.nixlore.dev>
In-Reply-To: <590048@nixpkgs.nixlore.dev>
References: <590048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590048/commits/635586d791aad921881213cb33ef693bf9cf3b15
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/onvif-python/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/onvif-python/default.nix b/pkgs/development/python-modules/onvif-python/default.nix
index 14d974898c3e..5f9575116bc8 100644
--- a/pkgs/development/python-modules/onvif-python/default.nix
+++ b/pkgs/development/python-modules/onvif-python/default.nix
@@ -22,10 +22,7 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-srLi8RzEqbV2Qre78d2QvGXXaqzuirhBOAT0wJkPzZE=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "wheel>=0.48.0,<1.0.0" "wheel"
-  '';
+  pythonRemoveBuildSystem = [ "wheel" ];
 
   build-system = [ setuptools ];
 
