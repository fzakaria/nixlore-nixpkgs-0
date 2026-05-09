From: "Josh Hoffer" <jhoffer@sansorgan.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chromium: avoid references to original version
Date: Sat, 09 May 2026 06:00:30 +0000
Message-ID: <518279.patch.ae6601a6c33f@nixpkgs.nixlore.dev>
In-Reply-To: <518279@nixpkgs.nixlore.dev>
References: <518279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518279/commits/ae6601a6c33fa0e3e2d16c25f3a30e1a4e70a4da
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When enableWideVine is true, then there is a second layer so
we need to avoid creating symlinks to the original derivation.
---
 pkgs/applications/networking/browsers/chromium/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
index a4997eb3d576..3c058a84ed64 100644
--- a/pkgs/applications/networking/browsers/chromium/default.nix
+++ b/pkgs/applications/networking/browsers/chromium/default.nix
@@ -204,7 +204,7 @@ stdenv.mkDerivation {
       ln -s "$out/bin/chromium" "$out/bin/chromium-browser"
 
       mkdir -p "$out/share"
-      for f in '${chromium.browser}'/share/*; do
+      for f in '${chromiumWV}'/share/*; do
         ln -s -t "$out/share/" "$f"
       done
     '';
