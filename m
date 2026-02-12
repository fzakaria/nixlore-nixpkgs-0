From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] balatro: fix '$src/[Aa]ssets' un-nestling
Date: Thu, 12 Feb 2026 14:31:09 +0000
Message-ID: <489805.patch.80e48825aea5@nixpkgs.nixlore.dev>
In-Reply-To: <489805@nixpkgs.nixlore.dev>
References: <489805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489805/commits/80e48825aea5abb8f83659ed58214d6311a7d333
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this block was dropped while I was rebasing changes on the
PR.
---
 pkgs/by-name/ba/balatro/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ba/balatro/package.nix b/pkgs/by-name/ba/balatro/package.nix
index ff6fb1ab4a43..5e06b59caec2 100644
--- a/pkgs/by-name/ba/balatro/package.nix
+++ b/pkgs/by-name/ba/balatro/package.nix
@@ -100,6 +100,14 @@ stdenv.mkDerivation (finalAttrs: {
     tmpdir=$(mktemp -d)
     7z x ${finalAttrs.src} -o$tmpdir -y
 
+    if [ -d "$tmpdir/assets" ]; then
+      mv "$tmpdir/assets/"* "$tmpdir/"
+      rmdir "$tmpdir/assets"
+    elif [ -d "$tmpdir/Assets" ]; then
+      mv "$tmpdir/Assets/"* "$tmpdir/"
+      rmdir "$tmpdir/Assets"
+    fi
+
     ${lib.optionalString withBridgePatch ''
       cp ${./bridge_detour.lua} $tmpdir/bridge_detour.lua
 
