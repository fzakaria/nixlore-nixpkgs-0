From: "Gambled23" <ipog71@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] future-cursors: init
Date: Wed, 13 May 2026 21:24:27 +0000
Message-ID: <519926.patch.6f8419187f6b@nixpkgs.nixlore.dev>
In-Reply-To: <519926@nixpkgs.nixlore.dev>
References: <519926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519926/commits/6f8419187f6b1a2647b089feab6a513e6ad874b6
X-GitHub-Login: Gambled23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fu/future-cursors/package.nix | 65 ++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/fu/future-cursors/package.nix

diff --git a/pkgs/by-name/fu/future-cursors/package.nix b/pkgs/by-name/fu/future-cursors/package.nix
new file mode 100644
index 000000000000..953fc0fd0ef8
--- /dev/null
+++ b/pkgs/by-name/fu/future-cursors/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenvNoCC,
+  cairosvg,
+  inkscape,
+  xcursorgen,
+}:
+stdenvNoCC.mkDerivation {
+  pname = "future-cursors";
+  version = "0-unstable-2021-09-18";
+
+  src = fetchFromGitHub {
+    owner = "yeyushengfan258";
+    repo = "future-cursors";
+    rev = "587c14d2f5bd2dc34095a4efbb1a729eb72a1d36";
+    hash = "sha256-ziEgMasNVhfzqeURjYJK1l5BeIHk8GK6C4ONHQR7FyY=";
+  };
+
+  nativeBuildInputs = [
+    cairosvg
+    inkscape
+    xcursorgen
+  ];
+
+  postPatch = ''
+    patchShebangs .
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    # Set up fontconfig cache directory to avoid errors
+    export FONTCONFIG_FILE=${inkscape}/etc/fonts/fonts.conf
+    export XDG_CACHE_HOME="$TMPDIR/cache"
+    mkdir -p "$XDG_CACHE_HOME/fontconfig"
+    
+    HOME="$NIX_BUILD_ROOT" ./build.sh
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -dm 755 $out/share/icons
+    
+    # Only copy directories that were actually built
+    for color in "" "-black" "-cyan" "-dark"; do
+      if [ -d "dist$color" ]; then
+        cp -pr "dist$color/"  "$out/share/icons/Future$color-cursors"
+      fi
+    done
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Future cursors for linux desktops";
+    homepage = "https://github.com/yeyushengfan258/future-cursors";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ gambled23 ];
+    platforms = platforms.linux;
+  };
+}
\ No newline at end of file
