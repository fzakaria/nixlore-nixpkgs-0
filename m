From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] dislocker: fix build on Darwin
Date: Sat, 07 Mar 2026 02:41:23 +0000
Message-ID: <497429.patch.24944d5eded2@nixpkgs.nixlore.dev>
In-Reply-To: <497429@nixpkgs.nixlore.dev>
References: <497429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497429/commits/24944d5eded27603d829c9872dafd23927f7663d
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dislocker/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/di/dislocker/package.nix b/pkgs/by-name/di/dislocker/package.nix
index 5b69c53d45ae..cb6450ee6a2d 100644
--- a/pkgs/by-name/di/dislocker/package.nix
+++ b/pkgs/by-name/di/dislocker/package.nix
@@ -29,6 +29,8 @@ stdenv.mkDerivation (finalAttrs: {
     mbedtls
   ];
 
+  env.CFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-DFUSE_DARWIN_ENABLE_EXTENSIONS=0";
+
   meta = {
     description = "Read BitLocker encrypted partitions in Linux";
     homepage = "https://github.com/Aorimn/dislocker";
