From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] banana-vera: drop
Date: Mon, 09 Feb 2026 22:28:23 +0000
Message-ID: <488888.patch.11e80c1e2c64@nixpkgs.nixlore.dev>
In-Reply-To: <488888@nixpkgs.nixlore.dev>
References: <488888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488888/commits/11e80c1e2c6490f29ce0a906bcb9473a6be8f74b
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/banana-vera/package.nix | 42 -------------------------
 pkgs/top-level/aliases.nix              |  1 +
 2 files changed, 1 insertion(+), 42 deletions(-)
 delete mode 100644 pkgs/by-name/ba/banana-vera/package.nix

diff --git a/pkgs/by-name/ba/banana-vera/package.nix b/pkgs/by-name/ba/banana-vera/package.nix
deleted file mode 100644
index c068230fb25c..000000000000
--- a/pkgs/by-name/ba/banana-vera/package.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  python310,
-  tcl,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "banana-vera";
-  version = "1.3.0-ubuntu";
-
-  src = fetchFromGitHub {
-    owner = "Epitech";
-    repo = "banana-vera";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-sSN3trSySJe3KVyrb/hc5HUGRS4M3c4UX9SLlzBM43c=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [
-    python310
-    python310.pkgs.boost
-    tcl
-  ];
-
-  cmakeFlags = [
-    "-DVERA_LUA=OFF"
-    "-DVERA_USE_SYSTEM_BOOST=ON"
-    "-DPANDOC=OFF"
-  ];
-
-  meta = {
-    mainProgram = "vera++";
-    description = "Fork of vera using python3.10";
-    homepage = "https://github.com/Epitech/banana-vera";
-    license = lib.licenses.boost;
-    maintainers = with lib.maintainers; [ sigmanificient ];
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 2694b0928e6b..1fe0b2f2c274 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -347,6 +347,7 @@ mapAliases {
   axmldec = throw "'axmldec' has been removed as it was broken and unmaintained for 8 years"; # Added 2025-05-17
   backlight-auto = throw "'backlight-auto' has been removed as it relies on Zig 0.12 which has been dropped."; # Added 2025-08-22
   badtouch = throw "'badtouch' has been renamed to/replaced by 'authoscope'"; # Converted to throw 2025-10-27
+  banana-vera = throw "'banana-vera' has been removed as it relies on python3.10"; # Added 2026-02-09
   bandwidth = throw "'bandwidth' has been removed due to lack of maintenance"; # Added 2025-09-01
   banking = saldo; # Added 2025-08-29
   barrier = throw "'barrier' has been removed as it is unmaintained. Consider 'deskflow' or 'input-leap' instead."; # Added 2025-09-29
