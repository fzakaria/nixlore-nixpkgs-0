From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] zita-lv2: init at 0-unstable-2026-11-27
Date: Wed, 09 Dec 2026 16:42:13 +0000
Message-ID: <599916.patch.b30534fc6e85@nixpkgs.nixlore.dev>
In-Reply-To: <599916@nixpkgs.nixlore.dev>
References: <599916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599916/commits/b30534fc6e85b00f8773f4009711af66154c4df4
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude (claude.ai) model Claude Sonnet 5.5
---
 pkgs/by-name/zi/zita-lv2/package.nix | 77 ++++++++++++++++++++++++++++
 1 file changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/zi/zita-lv2/package.nix

diff --git a/pkgs/by-name/zi/zita-lv2/package.nix b/pkgs/by-name/zi/zita-lv2/package.nix
new file mode 100644
index 000000000000..c82fef92c04b
--- /dev/null
+++ b/pkgs/by-name/zi/zita-lv2/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  pkg-config,
+  lv2,
+  fftwFloat,
+  fontconfig,
+  cairo,
+  libx11,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "zita-lv2";
+  # Upstream only ships an unversioned tarball; see passthru note below.
+  version = "0-unstable-2026-11-27";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchzip {
+    url = "https://web.archive.org/web/20261208210713/https://kokkinizita.linuxaudio.org/linuxaudio/downloads/zita-lv2-source.tar.xz";
+    hash = "sha256-xISuF3i0K3LaOZHAIuE+YIJVt0CqHiBbfNKRJDQOkPY=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    lv2
+    fftwFloat
+    fontconfig
+    cairo
+    libx11
+  ];
+
+  makeFlags = [
+    "PKGCONF=${stdenv.cc.targetPrefix}pkg-config"
+  ];
+
+  # Layout: the plugins (zita-*-lv2) statically link libzita-lv2x11, which
+  # must be built and installed into the local inc/ and lib/ first. The
+  # plugin Makefiles install into $(HOME)/.lv2, so we override HOME and move
+  # the result to $out/lib/lv2 afterwards.
+  buildPhase = ''
+    runHook preBuild
+
+    mkdir -p inc lib
+    make -C zita-lv2x11/source "''${makeFlags[@]}" -j"$NIX_BUILD_CORES"
+    make -C zita-lv2x11/source install
+
+    for plugin in zita-*-lv2; do
+      make -C "$plugin" "''${makeFlags[@]}" -j"$NIX_BUILD_CORES"
+    done
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib
+    for plugin in zita-*-lv2; do
+      make -C "$plugin" install HOME="$out/lib"
+    done
+    mv $out/lib/.lv2 $out/lib/lv2
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Zita LV2 plugins: auto-tuner, equaliser and look-ahead peak limiter";
+    homepage = "https://kokkinizita.linuxaudio.org/linuxaudio/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ magnetophon ];
+    platforms = [ "x86_64-linux" ];
+  };
+})
