From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/23] qrscan: drop
Date: Thu, 04 Sep 2025 23:24:18 +0000
Message-ID: <440273.patch.76b0460b599a@nixpkgs.nixlore.dev>
In-Reply-To: <440273@nixpkgs.nixlore.dev>
References: <440273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440273/commits/76b0460b599a75c067e4d9fbba1c3898399622ef
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qr/qrscan/package.nix | 45 ------------------------------
 pkgs/top-level/aliases.nix         |  1 +
 2 files changed, 1 insertion(+), 45 deletions(-)
 delete mode 100644 pkgs/by-name/qr/qrscan/package.nix

diff --git a/pkgs/by-name/qr/qrscan/package.nix b/pkgs/by-name/qr/qrscan/package.nix
deleted file mode 100644
index bd4a3f528bc2..000000000000
--- a/pkgs/by-name/qr/qrscan/package.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  clang_15,
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  stdenv,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "qrscan";
-  version = "0.1.9";
-
-  src = fetchFromGitHub {
-    owner = "sayanarijit";
-    repo = "qrscan";
-    rev = "v${version}";
-    hash = "sha256-nAUZUE7NppsCAV8UyR8+OkikT4nJtnamsSVeyNz21EQ=";
-  };
-
-  nativeBuildInputs = [
-    (rustPlatform.bindgenHook.overrideAttrs {
-      libclang = clang_15.cc.lib;
-    })
-  ];
-
-  cargoHash = "sha256-hBDB/Cp8JTk9hF3qDBCb7LicUZdpXHm2i2dsuw5geO4=";
-
-  checkFlags = [
-    # requires filesystem write access
-    "--skip=tests::test_export_files"
-    "--skip=tests::test_scan_from_stdin"
-    "--skip=tests::test_scan_jpeg_file"
-    "--skip=tests::test_scan_no_content"
-    "--skip=tests::test_scan_png_file"
-  ];
-
-  meta = with lib; {
-    description = "Scan a QR code in the terminal using the system camera or a given image";
-    mainProgram = "qrscan";
-    homepage = "https://github.com/sayanarijit/qrscan";
-    license = licenses.mit;
-    broken = stdenv.hostPlatform.isDarwin;
-    maintainers = [ maintainers.sayanarijit ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index fad65e2c5450..7ef17f7c2217 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2078,6 +2078,7 @@ mapAliases {
   qcachegrind = throw "'qcachegrind' has been removed, as it depends on KDE Gear 5, which has reached EOL"; # Added 2025-08-20
   qflipper = qFlipper; # Added 2022-02-11
   qnial = throw "'qnial' has been removed due to failing to build and being unmaintained"; # Added 2025-06-26
+  qrscan = throw "qrscan has been removed, as it does not build with supported LLVM versions"; # Added 2025-08-19
   qscintilla = libsForQt5.qscintilla; # Added 2023-09-20
   qscintilla-qt6 = qt6Packages.qscintilla; # Added 2023-09-20
   qt-video-wlr = throw "'qt-video-wlr' has been removed, as it depends on KDE Gear 5, which has reached EOL"; # Added 2025-08-20
