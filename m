From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] bounty: 0.1.0-unstable-2025-02-15 -> 1.0.16
Date: Sat, 14 Nov 2026 01:42:51 +0000
Message-ID: <587931.patch.4b43fb9f35b6@nixpkgs.nixlore.dev>
In-Reply-To: <587931@nixpkgs.nixlore.dev>
References: <587931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587931/commits/4b43fb9f35b699ca6ff32494e15a37224bd5cd08
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ghbountybot/cli/releases/tag/v1.0.16

Switch from a pinned revision to the tagged release, and add the missing updateScript and changelog.

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/bo/bounty/package.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/bo/bounty/package.nix b/pkgs/by-name/bo/bounty/package.nix
index cccd204c1fcc..e0fdcd547d4b 100644
--- a/pkgs/by-name/bo/bounty/package.nix
+++ b/pkgs/by-name/bo/bounty/package.nix
@@ -1,24 +1,25 @@
 {
   lib,
   fetchFromGitHub,
+  nix-update-script,
   rustPlatform,
   openssl,
   libgit2,
   pkg-config,
 }:
 
-rustPlatform.buildRustPackage {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "bounty";
-  version = "0.1.0-unstable-2025-02-15";
+  version = "1.0.16";
 
   src = fetchFromGitHub {
     owner = "ghbountybot";
     repo = "cli";
-    rev = "452c7545e611e0648de661f7f9c6444c157a3945";
-    hash = "sha256-0f+ad7mgFskESh9yW+Y53hCFmHmINyy1XgHyB14sK54=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/lKjgrtxjB/VrADfk0k/XilzBpc6i5QNdcysqSbjG4c=";
   };
 
-  cargoHash = "sha256-dlfoA5bWtyHrsviPdFd6O47D/cglvhJzChOboyu1Io0=";
+  cargoHash = "sha256-aYhh7IHPNWFKSYz45KrWIDQMn96p/cHsO/iOk+OhyA4=";
 
   doCheck = true;
 
@@ -34,11 +35,14 @@ rustPlatform.buildRustPackage {
     libgit2
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "CLI tool for bountybot.dev";
     homepage = "https://github.com/ghbountybot/cli";
+    changelog = "https://github.com/ghbountybot/cli/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ andrewgazelka ];
     mainProgram = "bounty";
   };
-}
+})
