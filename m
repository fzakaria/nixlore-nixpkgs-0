From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] x265: enable multibitdepth on aarch64-linux
Date: Wed, 25 Feb 2026 01:01:04 +0000
Message-ID: <493867.patch.1cd1fad7d30f@nixpkgs.nixlore.dev>
In-Reply-To: <493867@nixpkgs.nixlore.dev>
References: <493867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493867/commits/1cd1fad7d30fcf79b2013c5128ec95f26120da4d
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/x2/x265/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/x2/x265/package.nix b/pkgs/by-name/x2/x265/package.nix
index 9edaa146ad44..80ef96001f7c 100644
--- a/pkgs/by-name/x2/x265/package.nix
+++ b/pkgs/by-name/x2/x265/package.nix
@@ -15,9 +15,7 @@
   numactl,
 
   # Multi bit-depth support (8bit+10bit+12bit):
-  multibitdepthSupport ? (
-    stdenv.hostPlatform.is64bit && !(stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isLinux)
-  ),
+  multibitdepthSupport ? stdenv.hostPlatform.is64bit,
 
   # Other options:
   cliSupport ? true, # Build standalone CLI application
