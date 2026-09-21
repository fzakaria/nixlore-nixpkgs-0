From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] go_1_{26,27}: mark as supported on Windows
Date: Mon, 21 Sep 2026 23:09:35 +0000
Message-ID: <565671.patch.ab19dd676382@nixpkgs.nixlore.dev>
In-Reply-To: <565671@nixpkgs.nixlore.dev>
References: <565671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565671/commits/ab19dd6763824826cf71da2097f91c4157d78ba1
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/go/generic.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/go/generic.nix b/pkgs/development/compilers/go/generic.nix
index dd9973187819..9fedb3fdba15 100644
--- a/pkgs/development/compilers/go/generic.nix
+++ b/pkgs/development/compilers/go/generic.nix
@@ -172,7 +172,11 @@ lib.extendMkDerivation {
         license = lib.licenses.bsd3;
         teams = [ lib.teams.golang ];
         platforms =
-          lib.platforms.darwin ++ lib.platforms.linux ++ lib.platforms.wasi ++ lib.platforms.freebsd;
+          lib.platforms.darwin
+          ++ lib.platforms.linux
+          ++ lib.platforms.wasi
+          ++ lib.platforms.freebsd
+          ++ lib.platforms.windows;
         badPlatforms = [
           # Support for big-endian POWER < 8 was dropped in 1.9, but POWER8 users have less of a reason to run in big-endian mode than pre-POWER8 ones
           # So non-LE ppc64 is effectively unsupported, and Go SIGILLs on affordable ppc64 hardware
