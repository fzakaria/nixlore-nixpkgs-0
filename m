From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.logurich: migrate to pythonRelaxBuildSystemHook
Date: Wed, 18 Nov 2026 19:52:05 +0000
Message-ID: <590048.patch.5aa601c3a668@nixpkgs.nixlore.dev>
In-Reply-To: <590048@nixpkgs.nixlore.dev>
References: <590048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590048/commits/5aa601c3a668a2cf0190683966bb850e4904fdeb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/logurich/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/logurich/default.nix b/pkgs/development/python-modules/logurich/default.nix
index 5b83e2b03746..c5db79839180 100644
--- a/pkgs/development/python-modules/logurich/default.nix
+++ b/pkgs/development/python-modules/logurich/default.nix
@@ -21,10 +21,7 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-WkbE1bUWQWd/Zb9Nkv0HMNp9FK6QRceWmdm0zplD9HU=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.12.1,<0.13.0" "uv_build"
-  '';
+  pythonRelaxBuildSystem = [ "uv_build" ];
 
   pythonRelaxDeps = [ "rich" ];
 
