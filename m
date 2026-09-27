From: =?utf-8?q?Ga=C3=ABl_James?= <gaeljames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] rahasher: init at 1.8.3
Date: Sun, 27 Sep 2026 18:07:00 +0000
Message-ID: <567581.patch.1cc6b831fb8a@nixpkgs.nixlore.dev>
In-Reply-To: <567581@nixpkgs.nixlore.dev>
References: <567581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567581/commits/1cc6b831fb8af2d24b4d5c693fea40d4d9676c47
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: j-k <dev@j-k.io>
(cherry picked from commit 182fe7c059e273e9cb62ecb5e59bd2e951d30749)
---
 pkgs/by-name/ra/rahasher/package.nix | 87 ++++++++++++++++++++++++++++
 1 file changed, 87 insertions(+)
 create mode 100644 pkgs/by-name/ra/rahasher/package.nix

diff --git a/pkgs/by-name/ra/rahasher/package.nix b/pkgs/by-name/ra/rahasher/package.nix
new file mode 100644
index 000000000000..e3c0bffa13b2
--- /dev/null
+++ b/pkgs/by-name/ra/rahasher/package.nix
@@ -0,0 +1,87 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "rahasher";
+  version = "1.8.3";
+
+  src = fetchFromGitHub {
+    owner = "LeXofLeviafan";
+    repo = "RAHasher";
+    rev = finalAttrs.version;
+    fetchSubmodules = true;
+    hash = "sha256-PitP2MUNwkcCwNJTet3D+A4/RTWp7Xl5Fpc63o5KRFc=";
+  };
+
+  # The upstream Makefile derives src/RA_BuildVer.h from `.git/HEAD` by
+  # shelling out to `git describe` etc. (src/RAInterface/MakeBuildVer.sh).
+  # fetchFromGitHub doesn't keep a .git directory, so that rule can never
+  # fire in the sandbox. Drop the rule and drop in a static header instead;
+  # RAHasher only ever prints this version string, it doesn't use it for
+  # anything functional.
+  postPatch = ''
+    sed -i '/^src\/RA_BuildVer\.h: \.git\/HEAD/,+1d' Makefile.RAHasher
+
+    # The vendored zlib-1.3.1 (pulled in via the libchdr submodule for CHD
+    # support) calls read/write/close in gzread.c/gzwrite.c without
+    # including <unistd.h>, relying on old-style implicit declarations.
+    # GCC 14 made -Wimplicit-function-declaration an error by default
+    # (independent of -std), so demote it back to a warning explicitly.
+    sed -i 's/^CFLAGS=-Wall \$(INCLUDES)/CFLAGS=-Wall -Wno-error=implicit-function-declaration $(INCLUDES)/' Makefile.common
+
+    cat > src/RA_BuildVer.h <<EOF
+    #define RA_LIBRETRO_VERSION "${finalAttrs.version}.0"
+    #define RA_LIBRETRO_VERSION_SHORT "${finalAttrs.version}"
+    #define RA_LIBRETRO_VERSION_MAJOR ${lib.versions.major finalAttrs.version}
+    #define RA_LIBRETRO_VERSION_MINOR ${lib.versions.minor finalAttrs.version}
+    #define RA_LIBRETRO_VERSION_PATCH ${lib.versions.patch finalAttrs.version}
+    #define RA_LIBRETRO_VERSION_REVISION 0
+    #define RA_LIBRETRO_VERSION_PRODUCT "${finalAttrs.version}"
+    #define RA_LIBRETRO_VERSION_FULL "${finalAttrs.version}"
+    #define RA_LIBRETRO_VERSION_COMMIT_HASH ""
+    #define RA_LIBRETRO_VERSION_COMMIT_HASH_SHORT ""
+    EOF
+  '';
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  makeFlags = [
+    "-f"
+    "Makefile.RAHasher"
+    "HAVE_CHD=1"
+  ];
+
+  enableParallelBuilding = true;
+
+  # No `make install` target upstream; ARCH auto-detection in
+  # Makefile.common puts the binary in ./bin (x86) or ./bin64 (x64/arm64).
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 bin*/RAHasher $out/bin/RAHasher
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI utility for verifying ROM checksums with hashing methods used by RetroAchievements";
+    longDescription = ''
+      RAHasher computes ROM/disc checksums using the same hashing methods as
+      RetroAchievements (via the bundled rcheevos library), so you can look
+      up or verify RetroAchievements-compatible hashes for your ROM
+      collection from the command line. It's a CLI-friendly derivative of
+      RALibretro's built-in hasher, and supports CHD disc images.
+    '';
+    homepage = "https://github.com/LeXofLeviafan/RAHasher";
+    changelog = "https://github.com/LeXofLeviafan/RAHasher/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    mainProgram = "RAHasher";
+    maintainers = with lib.maintainers; [ gaelj ];
+  };
+})
