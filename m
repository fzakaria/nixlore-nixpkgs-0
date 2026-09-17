From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pplatex: drop
Date: Thu, 17 Sep 2026 15:24:55 +0000
Message-ID: <564261.patch.de4f0b8724fb@nixpkgs.nixlore.dev>
In-Reply-To: <564261@nixpkgs.nixlore.dev>
References: <564261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564261/commits/de4f0b8724fbe86fc2cafe3d3326add48c2d6125
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pp/pplatex/package.nix | 48 -----------------------------
 pkgs/top-level/aliases.nix          |  1 +
 2 files changed, 1 insertion(+), 48 deletions(-)
 delete mode 100644 pkgs/by-name/pp/pplatex/package.nix

diff --git a/pkgs/by-name/pp/pplatex/package.nix b/pkgs/by-name/pp/pplatex/package.nix
deleted file mode 100644
index 675bdfe78685..000000000000
--- a/pkgs/by-name/pp/pplatex/package.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  pcre,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "pplatex";
-  version = "1.0-unstable-2025-05-07";
-
-  src = fetchFromGitHub {
-    owner = "stefanhepp";
-    repo = "pplatex";
-    rev = "9f6cfb23c3b578f14ad2664cd754cb4a66dc790e";
-    sha256 = "sha256-vI7CujOn2J4qWiykTQj8wyRmfeTDvR0eiFKB2ElTNUk=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-  cmakeFlags = [
-    # https://github.com/NixOS/nixpkgs/issues/445447
-    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5")
-  ];
-
-  buildInputs = [
-    pcre
-  ];
-
-  installPhase = ''
-    runHook preInstall
-    install -Dm555 src/pplatex "$out"/bin/pplatex
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Tool to reformat the output of latex and friends into readable messages";
-    mainProgram = "pplatex";
-    homepage = "https://github.com/stefanhepp/pplatex";
-    license = lib.licenses.gpl3Plus;
-    maintainers = [ lib.maintainers.doronbehar ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 10043dd8b5d0..ab2f98b59d47 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2098,6 +2098,7 @@ mapAliases {
   pothos = throw "'pothos' has been removed as it relies on pcre, and is unmaintained upstream"; # Added 2026-06-17
   powerdns = throw "'powerdns' has been renamed to/replaced by 'pdns'"; # Converted to throw 2025-10-27
   powwow = throw "'powwow' has been removed, since it's unmaintained since 2021 and doesn't build with glibc 2.42"; # Added 2025-09-28
+  pplatex = throw "'pplatex' has been removed as it is unmaintained and depends on pcre, which is deprecated"; # Added 2026-09-17
   pqos-wrapper = throw "'pqos-wrapper' has been removed, since it's unmaintained since 2022 and archived upstream"; # Added 2026-05-13
   prboom-plus = throw "'prboom-plus' has been removed since it is unmaintained upstream."; # Added 2025-09-14
   preload = throw "'preload' has been removed due to lack of usage and being broken since its introduction into nixpkgs"; # Added 2025-11-29
