From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.clarifai-protocol: fix eval for unsupported python versions on darwin
Date: Wed, 03 Dec 2025 01:28:38 +0000
Message-ID: <467340.patch.97c33c709d1a@nixpkgs.nixlore.dev>
In-Reply-To: <467340@nixpkgs.nixlore.dev>
References: <467340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467340/commits/97c33c709d1aa1ea0880ec58677457135decd544
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3fdaab2108b7cb6ede27eda7f65640331bc29c94)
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
