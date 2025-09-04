From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/23] bfc: drop
Date: Thu, 04 Sep 2025 23:24:12 +0000
Message-ID: <440273.patch.8ee0bc5c9459@nixpkgs.nixlore.dev>
In-Reply-To: <440273@nixpkgs.nixlore.dev>
References: <440273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440273/commits/8ee0bc5c94593fcd2003736a776221a6c0de4027
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bf/bfc/package.nix | 44 ---------------------------------
 pkgs/top-level/aliases.nix      |  1 +
 2 files changed, 1 insertion(+), 44 deletions(-)
 delete mode 100644 pkgs/by-name/bf/bfc/package.nix

diff --git a/pkgs/by-name/bf/bfc/package.nix b/pkgs/by-name/bf/bfc/package.nix
deleted file mode 100644
index a1fcf0e730a4..000000000000
--- a/pkgs/by-name/bf/bfc/package.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  llvmPackages_13,
-  libxml2,
-  ncurses,
-  zlib,
-  stdenv,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "bfc";
-  version = "1.12.0";
-
-  src = fetchFromGitHub {
-    owner = "Wilfred";
-    repo = "bfc";
-    rev = version;
-    hash = "sha256-5pcvwCtXWEexvV3TS62dZ6Opg8ANP2L8B0Z8u/OQENU=";
-  };
-
-  cargoHash = "sha256-S8Fy0PRSUftljcX34Sj8MmlPW7Oob2yayPUA1RRxf8E=";
-
-  buildInputs = [
-    libxml2
-    ncurses
-    zlib
-  ];
-
-  env.LLVM_SYS_130_PREFIX = llvmPackages_13.llvm.dev;
-
-  # process didn't exit successfully: <...> SIGSEGV
-  doCheck = false;
-
-  meta = with lib; {
-    description = "Industrial-grade brainfuck compiler";
-    mainProgram = "bfc";
-    homepage = "https://bfc.wilfred.me.uk";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ figsoda ];
-    broken = stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isLinux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d5aa0f5221bb..5c82fd070729 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -514,6 +514,7 @@ mapAliases {
   beatsabermodmanager = throw "'beatsabermodmanager' has been removed due to lack of upstream maintainenance. Consider using 'bs-manager' instead"; # Added 2025-03-18
   betterbird = throw "betterbird has been removed as there were insufficient maintainer resources to keep up with security updates"; # Added 2024-10-25
   betterbird-unwrapped = throw "betterbird has been removed as there were insufficient maintainer resources to keep up with security updates"; # Added 2024-10-25
+  bfc = throw "bfc has been removed, as it does not build with supported LLVM versions"; # Added 2025-08-10
   bibata-extra-cursors = throw "bibata-cursors has been removed as it was broken"; # Added 2024-07-15
   bitbucket-server-cli = throw "bitbucket-server-cli has been removed due to lack of maintenance upstream."; # Added 2025-05-27
   bitcoin-abc = throw "bitcoin-abc has been removed due to a lack of maintanance"; # Added 2025-06-17
