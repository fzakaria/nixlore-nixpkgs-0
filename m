From: "griffi-gh" <prasol258@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nuvio-engine: init at 0.1.7
Date: Sat, 18 Jul 2026 00:02:33 +0000
Message-ID: <543092.patch.ab9e181c441b@nixpkgs.nixlore.dev>
In-Reply-To: <543092@nixpkgs.nixlore.dev>
References: <543092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543092/commits/ab9e181c441ba1099725180eafc4a5fcb941885b
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nuvio-engine/package.nix | 77 ++++++++++++++++++++++++
 pkgs/by-name/nu/nuvio-engine/update.sh   | 26 ++++++++
 2 files changed, 103 insertions(+)
 create mode 100644 pkgs/by-name/nu/nuvio-engine/package.nix
 create mode 100755 pkgs/by-name/nu/nuvio-engine/update.sh

diff --git a/pkgs/by-name/nu/nuvio-engine/package.nix b/pkgs/by-name/nu/nuvio-engine/package.nix
new file mode 100644
index 000000000000..c2a46962cfd2
--- /dev/null
+++ b/pkgs/by-name/nu/nuvio-engine/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  boost186,
+  cmake,
+  gitMinimal,
+  openssl,
+}:
+let
+  # keep consistent with cmake/Dependencies.cmake
+  boost = boost186;
+  libtorrent-src = fetchFromGitHub {
+    owner = "arvidn";
+    repo = "libtorrent";
+    rev = "740a0b9aeabe00e762cc0efe4a0f27593db2550b";
+    hash = "sha256-JbNOKzB830VQkZjC8ZAmzbu/7nkAgyD8cOr22uYbIGQ=";
+    fetchSubmodules = true;
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nuvio-engine";
+  version = "0.1.7";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "NuvioMedia";
+    repo = "nuvio-engine";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-vxx4N5NK/uTKiHu/rU9VyLKTBMfp7hPACeCHwFua608=";
+  };
+
+  postUnpack = ''
+    cp -r --no-preserve=mode ${libtorrent-src} libtorrent
+  '';
+
+  buildInputs = [
+    openssl
+  ];
+  nativeBuildInputs = [
+    cmake
+    gitMinimal
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "FETCHCONTENT_FULLY_DISCONNECTED" true)
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_NUVIO_BOOST" "${lib.getDev boost}/include")
+    (lib.cmakeBool "NUVIO_ENGINE_BUILD_SHARED" true)
+    (lib.cmakeBool "NUVIO_ENGINE_ENABLE_LIBTORRENT" true)
+    (lib.cmakeBool "NUVIO_ENGINE_BUILD_TESTS" finalAttrs.finalPackage.doCheck)
+  ];
+  preConfigure = ''
+    appendToVar cmakeFlags "-DFETCHCONTENT_SOURCE_DIR_NUVIO_LIBTORRENT=$NIX_BUILD_TOP/libtorrent"
+  '';
+
+  doCheck = true;
+
+  __darwinAllowLocalNetworking = true;
+
+  passthru = {
+    inherit libtorrent-src;
+    updateScript = ./update.sh;
+  };
+
+  meta = {
+    description = "Cross-platform torrent streaming engine";
+    homepage = "https://github.com/NuvioMedia/nuvio-engine";
+    changelog = "https://github.com/NuvioMedia/nuvio-engine/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      griffi-gh
+    ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
diff --git a/pkgs/by-name/nu/nuvio-engine/update.sh b/pkgs/by-name/nu/nuvio-engine/update.sh
new file mode 100755
index 000000000000..1484be0948c3
--- /dev/null
+++ b/pkgs/by-name/nu/nuvio-engine/update.sh
@@ -0,0 +1,26 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p nix nix-update nurl gnused gnugrep
+
+set -euo pipefail
+
+nixpkgs="$(git rev-parse --show-toplevel)"
+cd "$nixpkgs"
+
+pkg=pkgs/by-name/nu/nuvio-engine/package.nix
+
+nix-update nuvio-engine
+
+# update libtorrent-src pin
+src="$(nix-build --no-out-link -A nuvio-engine.src)"
+deps="$src/cmake/Dependencies.cmake"
+newRev="$(grep -oP '^\s*GIT_TAG\s+\K[0-9a-f]{40}' "$deps")"
+oldRev="$(nix-instantiate --eval --raw -A nuvio-engine.libtorrent-src.rev)"
+if [[ "$newRev" != "$oldRev" ]]; then
+  oldHash="$(nix-instantiate --eval --raw -A nuvio-engine.libtorrent-src.outputHash)"
+  newHash="$(nurl --hash --submodules https://github.com/arvidn/libtorrent "$newRev")"
+  sed -i -e "s|$oldRev|$newRev|" -e "s|$oldHash|$newHash|" "$pkg"
+fi
+
+# update boost pin
+boostVersion="$(grep -oP 'boost\.io/release/\K[0-9]+\.[0-9]+' "$deps")"
+sed -i -E "s/\bboost[0-9]+\b/boost${boostVersion//./}/g" "$pkg"
