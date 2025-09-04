From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/23] wavm: drop
Date: Thu, 04 Sep 2025 23:24:17 +0000
Message-ID: <440273.patch.e9c5e33a3f29@nixpkgs.nixlore.dev>
In-Reply-To: <440273@nixpkgs.nixlore.dev>
References: <440273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440273/commits/e9c5e33a3f2908ad90b0b3ecd4f19399b1d2f648
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wavm/package.nix | 32 --------------------------------
 pkgs/top-level/aliases.nix       |  1 +
 2 files changed, 1 insertion(+), 32 deletions(-)
 delete mode 100644 pkgs/by-name/wa/wavm/package.nix

diff --git a/pkgs/by-name/wa/wavm/package.nix b/pkgs/by-name/wa/wavm/package.nix
deleted file mode 100644
index d56fba46cb56..000000000000
--- a/pkgs/by-name/wa/wavm/package.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  lib,
-  llvmPackages_12,
-  fetchFromGitHub,
-  cmake,
-}:
-
-llvmPackages_12.stdenv.mkDerivation (finalAttrs: {
-  pname = "wavm";
-  version = "2022-05-14";
-
-  src = fetchFromGitHub {
-    owner = "WAVM";
-    repo = "WAVM";
-    rev = "nightly/${finalAttrs.version}";
-    hash = "sha256-SHz+oOOkwvVZucJYFSyZc3MnOAy1VatspmZmOAXYAWA=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    llvmPackages_12.llvm
-  ];
-
-  meta = with lib; {
-    description = "WebAssembly Virtual Machine";
-    mainProgram = "wavm";
-    homepage = "https://wavm.github.io";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ ereslibre ];
-    platforms = platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 3411546b016d..fad65e2c5450 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2525,6 +2525,7 @@ mapAliases {
   ### W ###
   w_scan = throw "'w_scan' has been removed due to lack of upstream maintenance"; # Added 2025-08-29
   wakatime = wakatime-cli; # 2024-05-30
+  wavm = throw "wavm has been removed, as it does not build with supported LLVM versions"; # Added 2025-08-10
   wal_e = throw "wal_e was removed as it is unmaintained upstream and depends on the removed boto package; upstream recommends using wal-g or pgbackrest"; # Added 2024-09-22
   wapp = tclPackages.wapp; # Added 2024-10-02
   wavebox = throw "'wavebox' has been removed due to lack of maintenance in nixpkgs"; # Added 2025-06-24
