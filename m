From: "ign1x" <ign1x@ign1x.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pebrel: init at 1.9.1
Date: Sat, 26 Sep 2026 08:58:02 +0000
Message-ID: <567107.patch.fb41dc83804b@nixpkgs.nixlore.dev>
In-Reply-To: <567107@nixpkgs.nixlore.dev>
References: <567107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567107/commits/fb41dc83804bca9263dcc6ea69a8e71e6135651c
X-GitHub-Login: Ign1x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package the Linux preview and track GitHub Releases.

Assisted-by: Codex (OpenAI GPT-6)
---
 maintainers/maintainer-list.nix    |  5 +++
 pkgs/by-name/pe/pebrel/package.nix | 66 ++++++++++++++++++++++++++++++
 2 files changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/pe/pebrel/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 44e6466a4f63..df915213a47e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12029,6 +12029,11 @@
     githubId = 55025025;
     name = "Feather Lin";
   };
+  ign1x = {
+    github = "Ign1x";
+    githubId = 115052661;
+    name = "Ign1x";
+  };
   igor-ramazanov = {
     email = "personal@igorramazanov.tech";
     github = "igor-ramazanov";
diff --git a/pkgs/by-name/pe/pebrel/package.nix b/pkgs/by-name/pe/pebrel/package.nix
new file mode 100644
index 000000000000..707db3c03939
--- /dev/null
+++ b/pkgs/by-name/pe/pebrel/package.nix
@@ -0,0 +1,66 @@
+{
+  autoPatchelfHook,
+  dpkg,
+  fetchurl,
+  lib,
+  libglvnd,
+  libxcb,
+  libxkbcommon,
+  nix-update-script,
+  stdenv,
+  wayland,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pebrel";
+  version = "1.9.1";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchurl {
+    url = "https://github.com/Kuddev/pebrel/releases/download/v${finalAttrs.version}/Pebrel-v${finalAttrs.version}-linux-x64-preview.deb";
+    hash = "sha256-KNwBXCQx+rOSKQivJ4S/QKqoqSJAFzCWJ9kVT5yOg30=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    dpkg
+  ];
+  buildInputs = [
+    libglvnd
+    libxcb
+    libxkbcommon
+    stdenv.cc.cc.lib
+    wayland
+  ];
+
+  dontUnpack = true;
+  dontStrip = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    dpkg-deb -x "$src" "$out"
+    mv "$out/usr/bin" "$out/bin"
+    mv "$out/usr/share" "$out/share"
+    rmdir "$out/usr"
+    substituteInPlace "$out/share/applications/io.github.kuddev.pebrel.desktop" \
+      --replace-fail 'Exec=pebrel' "Exec=$out/bin/pebrel"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--use-github-releases" ];
+  };
+
+  meta = {
+    description = "GPU-accelerated terminal for local and remote workflows";
+    homepage = "https://github.com/Kuddev/pebrel";
+    changelog = "https://github.com/Kuddev/pebrel/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ ign1x ];
+    mainProgram = "pebrel";
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
