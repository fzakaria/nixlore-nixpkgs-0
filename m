From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.clarifai-protocol: fix eval for unsupported python versions on darwin
Date: Mon, 01 Dec 2025 14:37:20 +0000
Message-ID: <466838.patch.3fdaab2108b7@nixpkgs.nixlore.dev>
In-Reply-To: <466838@nixpkgs.nixlore.dev>
References: <466838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466838/commits/3fdaab2108b7cb6ede27eda7f65640331bc29c94
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/clarifai-protocol/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/clarifai-protocol/default.nix b/pkgs/development/python-modules/clarifai-protocol/default.nix
index 16efdbca2878..17e76e1dba95 100644
--- a/pkgs/development/python-modules/clarifai-protocol/default.nix
+++ b/pkgs/development/python-modules/clarifai-protocol/default.nix
@@ -51,7 +51,7 @@ buildPythonPackage rec {
     platform = systemToPlatform.${stdenv.hostPlatform.system} or (throw "unsupported system");
     hash =
       if stdenv.hostPlatform.isDarwin then
-        hashes."${pythonVersionNoDot}-darwin"
+        hashes."${pythonVersionNoDot}-darwin" or (throw "unsupported system/python version combination")
       else
         hashes."${pythonVersionNoDot}-${stdenv.hostPlatform.system}"
           or (throw "unsupported system/python version combination");
