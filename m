From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rio: fix Darwin build
Date: Sun, 10 Aug 2025 23:44:07 +0000
Message-ID: <432653.patch.332aac6d8848@nixpkgs.nixlore.dev>
In-Reply-To: <432653@nixpkgs.nixlore.dev>
References: <432653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432653/commits/332aac6d88489834ccb1110781a7c4efce44b6fa
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Link: https://hydra.nixos.org/build/304164939/nixlog/4

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ri/rio/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ri/rio/package.nix b/pkgs/by-name/ri/rio/package.nix
index 089196927553..b9f215072735 100644
--- a/pkgs/by-name/ri/rio/package.nix
+++ b/pkgs/by-name/ri/rio/package.nix
@@ -60,6 +60,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoHash = "sha256-I0LSUzMH6tyn6/Y74FApEdo0/m+6fa8UK0hzVBxA7F8=";
 
   nativeBuildInputs = [
+    rustPlatform.bindgenHook
     ncurses
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
