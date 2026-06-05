From: "Jack Rosenberg" <mail@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] securefs: drop
Date: Fri, 05 Jun 2026 12:15:50 +0000
Message-ID: <528379.patch.c0469ffbba5b@nixpkgs.nixlore.dev>
In-Reply-To: <528379@nixpkgs.nixlore.dev>
References: <528379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528379/commits/c0469ffbba5b21dd299722108c8f3d873ccd85d9
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/securefs/package.nix | 136 ---------------------------
 pkgs/by-name/si/sirikali/package.nix |   4 +-
 pkgs/top-level/aliases.nix           |   1 +
 3 files changed, 2 insertions(+), 139 deletions(-)
 delete mode 100644 pkgs/by-name/se/securefs/package.nix

diff --git a/pkgs/by-name/se/securefs/package.nix b/pkgs/by-name/se/securefs/package.nix
deleted file mode 100644
index ab4a8825d966..000000000000
--- a/pkgs/by-name/se/securefs/package.nix
+++ /dev/null
@@ -1,136 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  abseil-cpp,
-  boost,
-  cryptopp,
-  fuse,
-  libargon2,
-  protobuf,
-  sqlite,
-  tclap,
-  _experimental-update-script-combinators,
-  nix-update-script,
-}:
-
-let
-  fruit = stdenv.mkDerivation (finalAttrs: {
-    pname = "fruit";
-    version = "3.7.1-unstable-2025-05-12";
-
-    src = fetchFromGitHub {
-      owner = "google";
-      repo = "fruit";
-      rev = "19f5c05466565ef507a196b33de08f1c96dd0e58";
-      hash = "sha256-amBwZ/9GmW8kf70lXP0iN2G1iflJLaf3crn/Ped7Zz8=";
-    };
-
-    nativeBuildInputs = [ cmake ];
-
-    buildInputs = [ boost ];
-
-    cmakeFlags = [
-      (lib.cmakeBool "BUILD_SHARED_LIBS" true)
-      (lib.cmakeBool "FRUIT_USES_BOOST" true)
-    ];
-
-    meta = {
-      description = "Dependency injection framework for C++";
-      homepage = "https://github.com/google/fruit";
-      license = lib.licenses.asl20;
-      platforms = lib.platforms.linux;
-    };
-  });
-
-  uni-algo = stdenv.mkDerivation (finalAttrs: {
-    pname = "uni-algo";
-    version = "1.2.0";
-
-    src = fetchFromGitHub {
-      owner = "uni-algo";
-      repo = "uni-algo";
-      tag = "v${finalAttrs.version}";
-      hash = "sha256-IyQrL/DWDj87GplSGJC4iQJAzNURLh9TRko5l+EIfuU=";
-    };
-
-    nativeBuildInputs = [ cmake ];
-
-    meta = {
-      description = "Unicode Algorithms Implementation for C/C++";
-      homepage = "https://github.com/uni-algo/uni-algo";
-      license = lib.licenses.mit;
-      platforms = lib.platforms.unix;
-    };
-  });
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "securefs";
-  version = "2.0.0";
-
-  src = fetchFromGitHub {
-    owner = "netheril96";
-    repo = "securefs";
-    tag = "v${finalAttrs.version}";
-    fetchSubmodules = true;
-    hash = "sha256-ZY6FE8DCLip8p5eWqBtkVNxhGQp8zAVhkhM6kUsBZXo=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-
-  buildInputs = [
-    abseil-cpp
-    cryptopp
-    fruit
-    fuse
-    libargon2
-    protobuf
-    uni-algo
-    sqlite
-    tclap
-  ];
-
-  cmakeFlags = [
-    (lib.cmakeBool "SECUREFS_ENABLE_INTEGRATION_TEST" false)
-    (lib.cmakeBool "SECUREFS_ENABLE_UNIT_TEST" false)
-    (lib.cmakeBool "SECUREFS_USE_VCPKG" false)
-  ];
-
-  passthru = {
-    inherit fruit uni-algo;
-    updateScript = _experimental-update-script-combinators.sequence [
-      (nix-update-script {
-        attrPath = "securefs.fruit";
-        extraArgs = [ "--version=branch" ];
-      })
-      (nix-update-script { attrPath = "securefs.uni-algo"; })
-      (nix-update-script { })
-    ];
-  };
-
-  meta = {
-    homepage = "https://github.com/netheril96/securefs";
-    description = "Transparent encryption filesystem";
-    longDescription = ''
-      Securefs is a filesystem in userspace (FUSE) that transparently encrypts
-      and authenticates data stored. It is particularly designed to secure
-      data stored in the cloud.
-      Securefs mounts a regular directory onto a mount point. The mount point
-      appears as a regular filesystem, where one can read/write/create files,
-      directories and symbolic links. The underlying directory will be
-      automatically updated to contain the encrypted and authenticated
-      contents.
-    '';
-    license = with lib.licenses; [
-      bsd2
-      mit
-    ];
-    platforms = lib.platforms.unix;
-    mainProgram = "securefs";
-  };
-})
diff --git a/pkgs/by-name/si/sirikali/package.nix b/pkgs/by-name/si/sirikali/package.nix
index 29f4d407479f..6e9421881eb4 100644
--- a/pkgs/by-name/si/sirikali/package.nix
+++ b/pkgs/by-name/si/sirikali/package.nix
@@ -12,7 +12,6 @@
   encfs,
   fscrypt-experimental,
   gocryptfs,
-  securefs,
   sshfs,
   libgcrypt,
   libsecret,
@@ -53,7 +52,6 @@ stdenv.mkDerivation (finalAttrs: {
         encfs
         fscrypt-experimental
         gocryptfs
-        securefs
         sshfs
       ]
     }"
@@ -69,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   meta = {
-    description = "Qt/C++ GUI front end to sshfs, ecryptfs-simple, cryfs, gocryptfs, securefs, fscrypt and encfs";
+    description = "Qt/C++ GUI front end to sshfs, ecryptfs-simple, cryfs, gocryptfs, fscrypt and encfs";
     homepage = "https://github.com/mhogomchungu/sirikali";
     changelog = "https://github.com/mhogomchungu/sirikali/blob/${finalAttrs.src.rev}/changelog";
     license = lib.licenses.gpl3Only;
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 461179a42573..4ab090e0a7a3 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1945,6 +1945,7 @@ mapAliases {
   SDL_compat = sdl12-compat; # Added 2026-05-19
   seafile-server = throw "'seafile-server' has been removed as it is unmaintained"; # Added 2025-08-21
   seahub = throw "'seahub' has been removed as it is unmaintained"; # Added 2025-08-21
+  securefs = throw "'securefs' has been removed as it depends on fuse2"; # Added 2026-05-05
   semantik = throw "'semantik' has been removed as it depended on EOL qt5 webengine"; # Added 2026-04-17
   semiphemeral = throw "'semiphemeral' has been removed as it is archived upstream"; # Added 2025-11-06
   sequoia = throw "'sequoia' has been renamed to/replaced by 'sequoia-sq'"; # Converted to throw 2025-10-27
