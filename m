From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/23] hobbes: drop
Date: Thu, 04 Sep 2025 23:24:19 +0000
Message-ID: <440273.patch.bdb083a6473e@nixpkgs.nixlore.dev>
In-Reply-To: <440273@nixpkgs.nixlore.dev>
References: <440273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440273/commits/bdb083a6473e1a31247fa7832d62e9a919cb9390
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/hobbes/package.nix | 64 ------------------------------
 pkgs/top-level/aliases.nix         |  1 +
 2 files changed, 1 insertion(+), 64 deletions(-)
 delete mode 100644 pkgs/by-name/ho/hobbes/package.nix

diff --git a/pkgs/by-name/ho/hobbes/package.nix b/pkgs/by-name/ho/hobbes/package.nix
deleted file mode 100644
index c89bab84c2ab..000000000000
--- a/pkgs/by-name/ho/hobbes/package.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  lib,
-  stdenv,
-  llvmPackages,
-  fetchFromGitHub,
-  cmake,
-  llvm_12,
-  ncurses,
-  readline,
-  zlib,
-  libxml2,
-  python3,
-}:
-llvmPackages.stdenv.mkDerivation {
-  pname = "hobbes";
-  version = "0-unstable-2025-04-23";
-
-  src = fetchFromGitHub {
-    owner = "morganstanley";
-    repo = "hobbes";
-    rev = "0829030be03d47f91075cbebd0c9565f44bf9911";
-    hash = "sha256-GZ26XL4++2MWQED2tVWeJ8HFcFQUXnXZ3+JCgdlAXNo=";
-  };
-
-  CXXFLAGS = [
-    "-Wno-error=missing-template-arg-list-after-template-kw"
-    "-Wno-error=deprecated-copy"
-  ];
-
-  nativeBuildInputs = [
-    cmake
-  ];
-
-  buildInputs = [
-    llvm_12
-    ncurses
-    readline
-    zlib
-    libxml2
-    python3
-  ];
-
-  doCheck = true;
-  checkTarget = "test";
-
-  meta = with lib; {
-    broken = stdenv.hostPlatform.isDarwin;
-    description = "Language and an embedded JIT compiler";
-    longDescription = ''
-      Hobbes is a a language, embedded compiler, and runtime for efficient
-      dynamic expression evaluation, data storage and analysis.
-    '';
-    homepage = "https://github.com/morganstanley/hobbes";
-    license = licenses.asl20;
-    maintainers = with maintainers; [
-      kthielen
-      thmzlt
-    ];
-    platforms = [
-      "x86_64-linux"
-      "x86_64-darwin"
-    ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 7ef17f7c2217..73a5d74cd570 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1161,6 +1161,7 @@ mapAliases {
   hiddify-app = throw "hiddify-app has been removed, since it is unmaintained"; # added 2025-08-20
   hll2390dw-cups = throw "The hll2390dw-cups package was dropped since it was unmaintained."; # Added 2024-06-21
   hoarder = throw "'hoarder' has been renamed to 'karakeep'"; # Added 2025-04-21
+  hobbes = throw "hobbes has been removed, as it does not build with supported LLVM versions"; # Added 2025-08-20
   hmetis = throw "'hmetis' has been removed as it was unmaintained and the upstream was unavailable"; # Added 2025-05-05
   hop-cli = throw "hop-cli has been removed as the service has been shut-down"; # Added 2024-08-13
   hpp-fcl = coal; # Added 2024-11-15
