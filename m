From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aptdec: drop
Date: Sun, 12 Oct 2025 21:34:18 +0000
Message-ID: <451469.patch.9a1ea2a33682@nixpkgs.nixlore.dev>
In-Reply-To: <451469@nixpkgs.nixlore.dev>
References: <451469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451469/commits/9a1ea2a336824263176e5c122810d315f7855d7f
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/aptdec/package.nix | 40 ------------------------------
 pkgs/top-level/aliases.nix         |  1 +
 2 files changed, 1 insertion(+), 40 deletions(-)
 delete mode 100644 pkgs/by-name/ap/aptdec/package.nix

diff --git a/pkgs/by-name/ap/aptdec/package.nix b/pkgs/by-name/ap/aptdec/package.nix
deleted file mode 100644
index ef2ce7375ac8..000000000000
--- a/pkgs/by-name/ap/aptdec/package.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  libpng,
-  libsndfile,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "aptdec";
-  version = "1.8.0";
-
-  src = fetchFromGitHub {
-    owner = "Xerbo";
-    repo = "aptdec";
-    tag = "v${version}";
-    hash = "sha256-5Pr2PlCPSEIWnThJXKcQEudmxhLJC2sVa9BfAOEKHB4=";
-    fetchSubmodules = true;
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-  buildInputs = [
-    libpng
-    libsndfile
-  ];
-
-  meta = with lib; {
-    description = "NOAA APT satellite imagery decoding library";
-    mainProgram = "aptdec";
-    homepage = "https://github.com/Xerbo/aptdec";
-    license = licenses.gpl2;
-    maintainers = with maintainers; [ alexwinter ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 9ba7cf1ac206..68af31262255 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -465,6 +465,7 @@ mapAliases {
   apple-sdk_10_14 = throw "apple-sdk_10_14 was removed as Nixpkgs no longer supprots macOS 10.14; see the 25.05 release notes"; # Added 2024-10-27
   apple-sdk_10_15 = throw "apple-sdk_10_15 was removed as Nixpkgs no longer supports macOS 10.15; see the 25.05 release notes"; # Added 2024-10-27
   appthreat-depscan = dep-scan; # Added 2024-04-10
+  aptdec = throw "aptdev has been removed, as it was archived upstream and broken"; # Added 2025-10-12
   arangodb = throw "arangodb has been removed, as it was unmaintained and the packaged version does not build with supported GCC versions"; # Added 2025-08-12
   arb = throw "'arb' has been removed as it has been merged into 'flint3'"; # Added 2025-03-28
   arc-browser = throw "arc-browser was removed due to being unmaintained"; # Added 2025-09-03
