From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ffmpeg: apply loongarch64 patch unconditionally
Date: Fri, 21 Aug 2026 13:18:31 +0000
Message-ID: <555060.patch.c0636b4af404@nixpkgs.nixlore.dev>
In-Reply-To: <555060@nixpkgs.nixlore.dev>
References: <555060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555060/commits/c0636b4af4040e4ce9ff67d9bc1b52bfed3adf96
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ffmpeg/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index 2c1bee61ae3f..fa006c0c3341 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -468,7 +468,7 @@ stdenv.mkDerivation (
       ++ optionals (lib.versionAtLeast version "5.1") [
         ./nvccflags-cpp14.patch
       ]
-      ++ optionals (lib.versionAtLeast version "8.1.2" && stdenv.hostPlatform.isLoongArch64) [
+      ++ optionals (lib.versionAtLeast version "8.1.2") [
         # https://code.ffmpeg.org/FFmpeg/FFmpeg/pulls/23825 (merged, but not backported to 8.1.x or 9.0.x)
         # As git.ffmpeg.org deploys Anubis, we cannot fetch this patch reliably from there.
         # So instead, we fetch it from Debian.
