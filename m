From: "4evy" <git@evy.pink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discord: allow overriding host and module sources
Date: Tue, 29 Sep 2026 12:34:44 +0000
Message-ID: <568238.patch.4d47e6b4d035@nixpkgs.nixlore.dev>
In-Reply-To: <568238@nixpkgs.nixlore.dev>
References: <568238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568238/commits/4d47e6b4d0354d9f116a14e631eca616194edc57
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Expose source as an optional argument so the host and native modules can be
pinned together, defaulting to the selected branch metadata
---
 pkgs/by-name/di/discord/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/discord/package.nix b/pkgs/by-name/di/discord/package.nix
index 510af8075a22..d30cc73d6885 100644
--- a/pkgs/by-name/di/discord/package.nix
+++ b/pkgs/by-name/di/discord/package.nix
@@ -1,6 +1,7 @@
 {
   # Package metadata
   pname ? "discord",
+  source ? (callPackage ./metadata.nix { }).${pname}.source,
   # Feature flags (cross-platform)
   withOpenASAR ? false,
   withVencord ? false,
@@ -42,7 +43,6 @@ let
 
   metadata = (callPackage ./metadata.nix { }).${pname};
   inherit (metadata)
-    source
     meta
     binaryName
     desktopName
@@ -50,7 +50,7 @@ let
     branch
     ;
 
-  pkgArgs = removeAttrs (args // metadata) [
+  pkgArgs = removeAttrs (args // metadata // { inherit source; }) [
     "branch"
     "self"
     "unwrappedDiscord"
