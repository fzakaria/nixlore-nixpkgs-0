From: "Slava Gorbunov" <slava@fizlesh.org.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Restrict to ghc < 9.12
Date: Mon, 27 Oct 2025 17:44:05 +0000
Message-ID: <456260.patch.c316b3deabce@nixpkgs.nixlore.dev>
In-Reply-To: <456260@nixpkgs.nixlore.dev>
References: <456260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456260/commits/c316b3deabce78783df6e382d1fef08ba739b4c4
X-GitHub-Login: sgrb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ghc/common-hadrian.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index 1097692029db..4bd05012e7f9 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -859,7 +859,7 @@ stdenv.mkDerivation (
       ghc-settings-edit "$settingsFile" \
       "windres command" "${toolPath "windres" installCC}"
     ''
-    + lib.optionalString stdenv.targetPlatform.isGhcjs ''
+    + lib.optionalString (stdenv.targetPlatform.isGhcjs && lib.versionOlder version "9.12") ''
       ghc-settings-edit "$settingsFile" \
         "JavaScript CPP command" "${toolPath "cc" installCC}"
       ghc-settings-edit "$settingsFile" \
