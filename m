From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remarkable-toolchain: fix noBrokenSymlinks check
Date: Sat, 11 Apr 2026 23:13:31 +0000
Message-ID: <509121.patch.7b4c294f0036@nixpkgs.nixlore.dev>
In-Reply-To: <509121@nixpkgs.nixlore.dev>
References: <509121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509121/commits/7b4c294f00368a47204f9b8877b34e73108f3f04
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/remarkable-toolchain/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/re/remarkable-toolchain/package.nix b/pkgs/by-name/re/remarkable-toolchain/package.nix
index e96c4075d863..f44823d20dd3 100644
--- a/pkgs/by-name/re/remarkable-toolchain/package.nix
+++ b/pkgs/by-name/re/remarkable-toolchain/package.nix
@@ -28,6 +28,11 @@ stdenv.mkDerivation (finalAttrs: {
   dontUnpack = true;
   dontBuild = true;
 
+  # The sysroot contains symlinks that point to paths only valid on the
+  # target device (e.g. /var/lock -> /run/lock), which is expected for a
+  # cross-compilation toolchain.
+  dontCheckForBrokenSymlinks = true;
+
   installPhase = ''
     mkdir -p $out
     ENVCLEANED=1 $src -y -d $out
