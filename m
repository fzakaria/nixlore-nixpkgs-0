From: "marcelmanz" <code@marcel.cool>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pi-coding-agent: fix jiti cache path and allow disabling it
Date: Sat, 01 Aug 2026 20:48:47 +0000
Message-ID: <548202.patch.d4bfcd0bf536@nixpkgs.nixlore.dev>
In-Reply-To: <548202@nixpkgs.nixlore.dev>
References: <548202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548202/commits/d4bfcd0bf536fbcf9304d5a2a6a3645a819777ef
X-GitHub-Login: marcelmanz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use os.homedir() instead, and let JITI_FS_CACHE=false turn the on-disk cache off.
---
 pkgs/by-name/pi/pi-coding-agent/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pi/pi-coding-agent/package.nix b/pkgs/by-name/pi/pi-coding-agent/package.nix
index eba7611d7ce7..393f9f5ac796 100644
--- a/pkgs/by-name/pi/pi-coding-agent/package.nix
+++ b/pkgs/by-name/pi/pi-coding-agent/package.nix
@@ -56,7 +56,7 @@ buildNpmPackage (finalAttrs: {
   # resulting in a cold recompile each time.
   postPatch = ''
     substituteInPlace packages/coding-agent/src/core/extensions/loader.ts \
-      --replace-fail 'moduleCache: false,' 'moduleCache: false, fsCache: path.join(process.env.XDG_CACHE_HOME || path.join(process.env.HOME || "", ".cache"), "pi", "jiti"),'
+      --replace-fail 'moduleCache: false,' 'moduleCache: false, fsCache: process.env.JITI_FS_CACHE !== "false" && path.join(process.env.XDG_CACHE_HOME || path.join(require("node:os").homedir(), ".cache"), "pi", "jiti"),'
   '';
 
   # Build workspace dependencies in order, then the coding-agent, using the
