From: "ign1x" <ign1x@ign1x.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] con-terminal: init at 0.1.0-beta.111
Date: Sat, 26 Sep 2026 08:48:33 +0000
Message-ID: <567099.patch.8b72c29e0d09@nixpkgs.nixlore.dev>
In-Reply-To: <567099@nixpkgs.nixlore.dev>
References: <567099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567099/commits/8b72c29e0d097e1ae0664beece2f0d1969bca4c5
X-GitHub-Login: Ign1x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package the Linux preview tarball and track GitHub Releases.

Assisted-by: Codex (OpenAI GPT-6)
---
 maintainers/maintainer-list.nix          |  5 ++
 pkgs/by-name/co/con-terminal/package.nix | 75 ++++++++++++++++++++++++
 2 files changed, 80 insertions(+)
 create mode 100644 pkgs/by-name/co/con-terminal/package.nix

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
diff --git a/pkgs/by-name/co/con-terminal/package.nix b/pkgs/by-name/co/con-terminal/package.nix
new file mode 100644
index 000000000000..23309e725b29
--- /dev/null
+++ b/pkgs/by-name/co/con-terminal/package.nix
@@ -0,0 +1,75 @@
+{
+  autoPatchelfHook,
+  dbus,
+  fetchurl,
+  fontconfig,
+  freetype,
+  lib,
+  libglvnd,
+  libx11,
+  libxcb,
+  libxcursor,
+  libxi,
+  libxkbcommon,
+  libxrandr,
+  nix-update-script,
+  stdenv,
+  wayland,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "con-terminal";
+  version = "0.1.0-beta.111";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchurl {
+    url = "https://github.com/nowledge-co/con-terminal/releases/download/v${finalAttrs.version}/con-${finalAttrs.version}-linux-x86_64.tar.gz";
+    hash = "sha256-NjO91Rb3EhVv9Xpea8fJP4krV6ElP6ps0et01X8DgdA=";
+  };
+
+  nativeBuildInputs = [ autoPatchelfHook ];
+  buildInputs = [
+    dbus
+    fontconfig
+    freetype
+    libglvnd
+    libx11
+    libxcb
+    libxcursor
+    libxi
+    libxkbcommon
+    libxrandr
+    stdenv.cc.cc.lib
+    wayland
+  ];
+
+  dontStrip = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 con "$out/bin/con"
+    install -Dm755 con-cli "$out/bin/con-cli"
+    install -Dm644 co.nowledge.con.png "$out/share/icons/hicolor/256x256/apps/co.nowledge.con.png"
+    install -Dm644 co.nowledge.con.desktop "$out/share/applications/co.nowledge.con.desktop"
+    substituteInPlace "$out/share/applications/co.nowledge.con.desktop" \
+      --replace-fail 'Exec=/usr/local/bin/con' "Exec=$out/bin/con"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--use-github-releases" ];
+  };
+
+  meta = {
+    description = "GPU-accelerated terminal emulator with a built-in AI agent harness";
+    homepage = "https://github.com/nowledge-co/con-terminal";
+    changelog = "https://github.com/nowledge-co/con-terminal/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ign1x ];
+    mainProgram = "con";
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
