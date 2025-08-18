From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zram-generator: disable tests on loongarch64
Date: Mon, 18 Aug 2025 19:18:36 +0000
Message-ID: <434797.patch.cefdec094691@nixpkgs.nixlore.dev>
In-Reply-To: <434797@nixpkgs.nixlore.dev>
References: <434797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434797/commits/cefdec094691dc1112917394b102e128c0992996
X-GitHub-Login: wegank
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
