From: "uku" <hi@uku.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] ninjabrain-bot: fix hash for 26.05
Date: Thu, 17 Sep 2026 12:27:11 +0000
Message-ID: <564197.patch.b770796e3522@nixpkgs.nixlore.dev>
In-Reply-To: <564197@nixpkgs.nixlore.dev>
References: <564197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564197/commits/b770796e35221e54a3300a8c158c59a802678f3e
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: the differences in Maven version between 26.05 (3.9.12)
and unstable (3.9.16 at the time of writing) change what plugin versions
are resolved at build time (eg. maven-resources-plugin), which therefore
causes a hash mismatch.
---
 pkgs/by-name/ni/ninjabrain-bot/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/ninjabrain-bot/package.nix b/pkgs/by-name/ni/ninjabrain-bot/package.nix
index 3935ba287790..4b6f7470286c 100644
--- a/pkgs/by-name/ni/ninjabrain-bot/package.nix
+++ b/pkgs/by-name/ni/ninjabrain-bot/package.nix
@@ -46,7 +46,7 @@ maven.buildMavenPackage (finalAttrs: {
   };
 
   mvnParameters = "assembly:single";
-  mvnHash = "sha256-EZqijVMLPsZJUZA6pLL1Z5HqSeXSFo82XYRIazVweYw=";
+  mvnHash = "sha256-50pjURUJ5hAq8qNOdPd0SGWc6U0bZ79V5hoPVg02JG0=";
 
   nativeBuildInputs = [
     makeWrapper
