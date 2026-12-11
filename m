From: "qrzbing" <qrzbing@foxmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] picgo: prune development dependencies
Date: Fri, 11 Dec 2026 02:54:38 +0000
Message-ID: <600600.patch.4157c48a0582@nixpkgs.nixlore.dev>
In-Reply-To: <600600@nixpkgs.nixlore.dev>
References: <600600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600600/commits/4157c48a0582d3bd336aa8f7664e225268782936
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tracking: #578375

Reinstall only production dependencies from the offline pnpm store after
building, removing devDependencies (including electron-builder and its
vendored 7zip-bin/7za binaries) and avoiding build-time nodejs shebang
references in the runtime closure.

(cherry picked from commit 224b886ef33c2eef5663656a1a74f555c132f8bb)
---
 pkgs/by-name/pi/picgo/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/pi/picgo/package.nix b/pkgs/by-name/pi/picgo/package.nix
index d79b7b52df12..1f2518d8de53 100644
--- a/pkgs/by-name/pi/picgo/package.nix
+++ b/pkgs/by-name/pi/picgo/package.nix
@@ -48,6 +48,12 @@ stdenv.mkDerivation (finalAttrs: {
 
     pnpm run build
 
+    # Reinstall production dependencies cleanly from the offline store rather than
+    # using `pnpm prune`, avoiding dangling symlinks and build-time nodejs shebangs
+    # in the runtime closure.
+    rm -rf node_modules
+    CI=true pnpm install --offline --frozen-lockfile --ignore-scripts --prod
+
     runHook postBuild
   '';
 
