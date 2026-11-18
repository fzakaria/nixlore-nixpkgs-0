From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.aiocomelit: migrate to pythonRelaxBuildSystemHook
Date: Wed, 18 Nov 2026 19:52:04 +0000
Message-ID: <590048.patch.573cc2db8740@nixpkgs.nixlore.dev>
In-Reply-To: <590048@nixpkgs.nixlore.dev>
References: <590048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590048/commits/573cc2db874012ec6c2b6cf37fcb503d9f6cf66c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiocomelit/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/aiocomelit/default.nix b/pkgs/development/python-modules/aiocomelit/default.nix
index 8c6c5aafbd12..73d9936c4dfc 100644
--- a/pkgs/development/python-modules/aiocomelit/default.nix
+++ b/pkgs/development/python-modules/aiocomelit/default.nix
@@ -26,10 +26,7 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-pjCjlgL/KqCDh/s2ALuf0xU90hsonae1j1E3KqGhnbM=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "setuptools>=84.2.1" "setuptools"
-  '';
+  pythonRelaxBuildSystem = true;
 
   pythonRelaxDeps = [ "orjson" ];
 
