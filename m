From: "Joost Nieuwenhuijse" <joost@newhouse.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fluida-lv2: init at 0.9.5
Date: Sun, 02 Nov 2025 12:41:51 +0000
Message-ID: <457790.patch.eb4edbad3017@nixpkgs.nixlore.dev>
In-Reply-To: <457790@nixpkgs.nixlore.dev>
References: <457790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457790/commits/eb4edbad30177ecf9e9d86265f55c4923b2b6499
X-GitHub-Login: joostn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fluida-lv2/package.nix | 53 ++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/fl/fluida-lv2/package.nix

diff --git a/pkgs/by-name/fl/fluida-lv2/package.nix b/pkgs/by-name/fl/fluida-lv2/package.nix
new file mode 100644
index 000000000000..71549bdd7721
--- /dev/null
+++ b/pkgs/by-name/fl/fluida-lv2/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  libX11,
+  cairo,
+  lv2,
+  fluidsynth,
+  writableTmpDirAsHomeHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fluida-lv2";
+  version = "0.9.5";
+
+  src = fetchFromGitHub {
+    owner = "brummer10";
+    repo = "Fluida.lv2";
+    tag = "v${finalAttrs.version}";
+    # submodule: https://github.com/brummer10/libxputty.git
+    fetchSubmodules = true;
+    hash = "sha256-5Oud5s81DIc7p/GAJT3i8FHHBh4y9uJqOxfchmX1nE4=";
+  };
+
+  nativeBuildInputs = [
+    writableTmpDirAsHomeHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    cairo
+    fluidsynth
+    libX11
+    lv2
+  ];
+
+  postInstall = ''
+    # Output files were installed in ~/.lv2
+    # copy to the output directory:
+    mkdir -p $out/lib/lv2
+    cp -r $HOME/.lv2/* $out/lib/lv2/
+  '';
+
+  meta = {
+    changelog = "https://github.com/brummer10/Fluida.lv2/releases/tag/v${finalAttrs.version}";
+    description = "Fluidsynth as LV2 plugin";
+    homepage = "https://github.com/brummer10/Fluida.lv2";
+    license = lib.licenses.gpl2;
+    maintainers = with lib.maintainers; [ joostn ];
+    platforms = [ "x86_64-linux" ];
+  };
+})
