From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] zram-generator: disable tests on loongarch64
Date: Wed, 20 Aug 2025 16:39:30 +0000
Message-ID: <435318.patch.67505f3e5a6e@nixpkgs.nixlore.dev>
In-Reply-To: <435318@nixpkgs.nixlore.dev>
References: <435318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435318/commits/67505f3e5a6e257df5b01734769e0139be905181
X-GitHub-Login: MultisampledNight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zr/zram-generator/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/zr/zram-generator/package.nix b/pkgs/by-name/zr/zram-generator/package.nix
index b433aa08ab63..18cfabbd3b0c 100644
--- a/pkgs/by-name/zr/zram-generator/package.nix
+++ b/pkgs/by-name/zr/zram-generator/package.nix
@@ -52,6 +52,9 @@ rustPlatform.buildRustPackage rec {
     export SYSTEMD_UTIL_DIR=$($PKG_CONFIG --variable=systemdutildir systemd)
   '';
 
+  # error[E0432]: unresolved import `self::consts`
+  doCheck = !stdenv.hostPlatform.isLoongArch64;
+
   dontCargoInstall = true;
 
   installFlags = [
