From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pn: drop
Date: Thu, 16 Oct 2025 23:28:28 +0000
Message-ID: <452759.patch.1c0ce51b141d@nixpkgs.nixlore.dev>
In-Reply-To: <452759@nixpkgs.nixlore.dev>
References: <452759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452759/commits/1c0ce51b141dcffac818d3e53a3c145f1326bce2
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pn/pn/package.nix | 37 ----------------------------------
 pkgs/top-level/aliases.nix     |  1 +
 2 files changed, 1 insertion(+), 37 deletions(-)
 delete mode 100644 pkgs/by-name/pn/pn/package.nix

diff --git a/pkgs/by-name/pn/pn/package.nix b/pkgs/by-name/pn/pn/package.nix
deleted file mode 100644
index 91adda540acf..000000000000
--- a/pkgs/by-name/pn/pn/package.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  libphonenumber,
-  icu,
-  protobuf,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "pn";
-  version = "0.9.0";
-
-  src = fetchFromGitHub {
-    owner = "Orange-OpenSource";
-    repo = "pn";
-    rev = "v${version}";
-    sha256 = "sha256-vRF9MPcw/hCreHVLD6QB7g1r0wQiZv1xrfzIHj1Yf9M=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [
-    libphonenumber
-    icu
-    protobuf
-  ];
-
-  meta = with lib; {
-    description = "Libphonenumber command-line wrapper";
-    mainProgram = "pn";
-    homepage = "https://github.com/Orange-OpenSource/pn";
-    license = licenses.asl20;
-    platforms = platforms.unix;
-    maintainers = [ maintainers.McSinyx ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index f7633dfb2ee1..adf73d978d67 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2100,6 +2100,7 @@ mapAliases {
   platypus = throw "platypus is unmaintained and has not merged Python3 support"; # Added 2025-03-20
   pleroma-otp = throw "'pleroma-otp' has been renamed to/replaced by 'pleroma'"; # Converted to throw 2024-10-17
   plex-media-player = throw "'plex-media-player' has been discontinued, the new official client is available as 'plex-desktop'"; # Added 2025-05-28
+  pn = throw "'pn' has been removed as upstream was archived in 2020"; # Added 2025-10-17
   plots = throw "'plots' has been replaced by 'gnome-graphs'"; # Added 2025-02-05
   pltScheme = racket; # Added 2013-02-24
   poac = cabinpkg; # Added 2025-01-22
