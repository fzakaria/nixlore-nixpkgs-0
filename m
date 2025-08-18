From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] androidenv: apply meta to Android fetchurl calls
Date: Mon, 18 Aug 2025 06:04:19 +0000
Message-ID: <434651.patch.843384b7fe5a@nixpkgs.nixlore.dev>
In-Reply-To: <434651@nixpkgs.nixlore.dev>
References: <434651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434651/commits/843384b7fe5ab0f5067842007661f7e1d1d8c662
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This sets an unfree license, which already applied to everything else in
androidenv, preventing accidental caching on Hydra.
---
 pkgs/development/mobile/androidenv/compose-android-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/mobile/androidenv/compose-android-packages.nix b/pkgs/development/mobile/androidenv/compose-android-packages.nix
index 44259a2f2e48..189c85f3cd8b 100644
--- a/pkgs/development/mobile/androidenv/compose-android-packages.nix
+++ b/pkgs/development/mobile/androidenv/compose-android-packages.nix
@@ -189,7 +189,7 @@ let
               archive:
               (fetchurl {
                 inherit (archive) url sha1;
-                preferLocalBuild = true;
+                inherit meta;
                 passthru = {
                   info = packageInfo;
                 };
