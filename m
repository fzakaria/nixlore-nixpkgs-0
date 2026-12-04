From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gwyddion: unbreak on darwin
Date: Fri, 04 Dec 2026 05:16:33 +0000
Message-ID: <597344.patch.eaed706de06d@nixpkgs.nixlore.dev>
In-Reply-To: <597344@nixpkgs.nixlore.dev>
References: <597344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597344/commits/eaed706de06d8cf445f58c50186f906f74574aac
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/by-name/gw/gwyddion/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/gw/gwyddion/package.nix b/pkgs/by-name/gw/gwyddion/package.nix
index b16d5b9e25d4..191f0a0d6538 100644
--- a/pkgs/by-name/gw/gwyddion/package.nix
+++ b/pkgs/by-name/gw/gwyddion/package.nix
@@ -34,7 +34,7 @@
   bzip2,
   zstdSupport ? true,
   zstd,
-  openglSupport ? !stdenv.hostPlatform.isDarwin,
+  openglSupport ? true,
   libepoxy,
 }:
 
@@ -92,8 +92,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       doronbehar
     ];
-    # never built on aarch64-darwin since first introduction in nixpkgs
-    broken = stdenv.hostPlatform.isDarwin;
     mainProgram = "gwyddion3";
   };
 })
