From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/20] tuxedo-drivers: fix updateScript to skip release candidates
Date: Wed, 18 Nov 2026 20:06:48 +0000
Message-ID: <590055.patch.54b1cd5c3ca6@nixpkgs.nixlore.dev>
In-Reply-To: <590055@nixpkgs.nixlore.dev>
References: <590055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590055/commits/54b1cd5c3ca6d502c97e1a250f676b499a18ae42
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The repository has v4.25.1_rc and v4.25.2_rc tags newer than the v4.25.0 release, and gitUpdater takes the highest tag, so the bot proposed the release candidate 4.25.1_rc. Ignore tags that end in _rc. No derivation change.

Assisted-by: Claude Code
---
 pkgs/os-specific/linux/tuxedo-drivers/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/tuxedo-drivers/default.nix b/pkgs/os-specific/linux/tuxedo-drivers/default.nix
index e9d73e6a8338..421423231894 100644
--- a/pkgs/os-specific/linux/tuxedo-drivers/default.nix
+++ b/pkgs/os-specific/linux/tuxedo-drivers/default.nix
@@ -52,6 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.updateScript = gitUpdater {
     rev-prefix = "v";
+    ignoredVersions = "_rc$";
   };
 
   meta = {
