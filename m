From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sidplayfp: Ignore tags with letters in them
Date: Sat, 11 Apr 2026 15:02:05 +0000
Message-ID: <508994.patch.77dc43ebb3fd@nixpkgs.nixlore.dev>
In-Reply-To: <508994@nixpkgs.nixlore.dev>
References: <508994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508994/commits/77dc43ebb3fd2751e2a615314dec940806d04460
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't want to keep adding suffixes to this exclusion rule... Just ignore anything that has a letter in it.

Leading `v` is stripped before the check, so this should work fine.
---
 pkgs/by-name/si/sidplayfp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/sidplayfp/package.nix b/pkgs/by-name/si/sidplayfp/package.nix
index ee3921edd4fb..391414fec8b8 100644
--- a/pkgs/by-name/si/sidplayfp/package.nix
+++ b/pkgs/by-name/si/sidplayfp/package.nix
@@ -72,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
     };
     updateScript = gitUpdater {
       rev-prefix = "v";
-      ignoredVersions = "(a|rc)";
+      ignoredVersions = "[a-zA-Z]";
     };
   };
 
