From: "ReStranger" <restranger@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] pi-coding-agent: bundle codemode worker and disable dotenv in bun build
Date: Mon, 31 Aug 2026 21:46:44 +0000
Message-ID: <558575.patch.f047a2661ea1@nixpkgs.nixlore.dev>
In-Reply-To: <558575@nixpkgs.nixlore.dev>
References: <558575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558575/commits/f047a2661ea16baf6912229e891920605214c865
X-GitHub-Login: ReStranger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add ./src/extensions/codemode/worker.ts to bun build entrypoints so the
  codemode sandbox worker is embedded into the standalone binary.
- Pass --no-compile-autoload-dotenv to avoid bundling environment variables
  from .env files into the executable during compilation.
---
 pkgs/by-name/pi/pi-coding-agent/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pi-coding-agent/package.nix b/pkgs/by-name/pi/pi-coding-agent/package.nix
index fbfe2c94dbe1..061a733f4736 100644
--- a/pkgs/by-name/pi/pi-coding-agent/package.nix
+++ b/pkgs/by-name/pi/pi-coding-agent/package.nix
@@ -60,8 +60,8 @@ buildNpmPackage (finalAttrs: {
     npm run build:offline
 
     pushd packages/coding-agent
-    bun build --compile --no-compile-autoload-bunfig \
-      ./dist/bun/cli.js ./src/utils/image-resize-worker.ts \
+    bun build --compile --no-compile-autoload-bunfig --no-compile-autoload-dotenv \
+      ./dist/bun/cli.js ./src/utils/image-resize-worker.ts ./src/extensions/codemode/worker.ts \
       --outfile $TMPDIR/pi
     popd
 
