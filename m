From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/21] lingua-franca: move env variable(s) into env for structuredAttrs
Date: Sun, 08 Feb 2026 23:38:15 +0000
Message-ID: <488526.patch.7c8dbb4ac20b@nixpkgs.nixlore.dev>
In-Reply-To: <488526@nixpkgs.nixlore.dev>
References: <488526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488526/commits/7c8dbb4ac20b93f7bbae58846f02e4814a2ece01
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lingua-franca/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/lingua-franca/package.nix b/pkgs/by-name/li/lingua-franca/package.nix
index 1950d43a33b0..cf62ecd7d974 100644
--- a/pkgs/by-name/li/lingua-franca/package.nix
+++ b/pkgs/by-name/li/lingua-franca/package.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [ jdk17_headless ];
 
-  _JAVA_HOME = "${jdk17_headless}/";
+  env._JAVA_HOME = "${jdk17_headless}/";
 
   postPatch = ''
     substituteInPlace bin/lfc \
