From: "ign1x" <ign1x@ign1x.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] agentero: init at 0.11.4
Date: Sat, 26 Sep 2026 08:32:37 +0000
Message-ID: <567093.patch.4933547c526f@nixpkgs.nixlore.dev>
In-Reply-To: <567093@nixpkgs.nixlore.dev>
References: <567093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567093/commits/4933547c526f540791580e0ea0fe0d55000cf413
X-GitHub-Login: Ign1x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the desktop application and separate command-line interface with GitHub Release update scripts.

Assisted-by: Codex (OpenAI GPT-6)
---
 maintainers/maintainer-list.nix          |  5 ++
 pkgs/by-name/ag/agentero-cli/package.nix | 53 ++++++++++++++
 pkgs/by-name/ag/agentero/package.nix     | 91 ++++++++++++++++++++++++
 3 files changed, 149 insertions(+)
 create mode 100644 pkgs/by-name/ag/agentero-cli/package.nix
 create mode 100644 pkgs/by-name/ag/agentero/package.nix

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
diff --git a/pkgs/by-name/ag/agentero-cli/package.nix b/pkgs/by-name/ag/agentero-cli/package.nix
new file mode 100644
index 000000000000..d255e1f441d9
--- /dev/null
+++ b/pkgs/by-name/ag/agentero-cli/package.nix
@@ -0,0 +1,53 @@
+{
+  autoPatchelfHook,
+  fetchurl,
+  lib,
+  nix-update-script,
+  openssl,
+  stdenv,
+  zlib,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "agentero-cli";
+  version = "0.11.4";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchurl {
+    url = "https://github.com/poco-ai/Agentero/releases/download/v${finalAttrs.version}/agentero-cli-${finalAttrs.version}-x86_64-unknown-linux-gnu.tar.gz";
+    hash = "sha256-GLbwxeb6Pgw0hnuE0cEXzFpzRdoQIqCQVUXxKteeS8A=";
+  };
+
+  nativeBuildInputs = [ autoPatchelfHook ];
+  buildInputs = [
+    openssl
+    stdenv.cc.cc.lib
+    zlib
+  ];
+
+  dontUnpack = true;
+  dontStrip = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p "$out/bin"
+    tar -xzf "$src" -C "$out/bin" agentero
+    mv "$out/bin/agentero" "$out/bin/agentero-cli"
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--use-github-releases" ];
+  };
+
+  meta = {
+    description = "Command-line interface for Agentero";
+    homepage = "https://github.com/poco-ai/Agentero";
+    changelog = "https://github.com/poco-ai/Agentero/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ign1x ];
+    mainProgram = "agentero-cli";
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
diff --git a/pkgs/by-name/ag/agentero/package.nix b/pkgs/by-name/ag/agentero/package.nix
new file mode 100644
index 000000000000..5b4a2d9b42a6
--- /dev/null
+++ b/pkgs/by-name/ag/agentero/package.nix
@@ -0,0 +1,91 @@
+{
+  autoPatchelfHook,
+  cairo,
+  dbus,
+  dpkg,
+  fetchurl,
+  gdk-pixbuf,
+  glib,
+  glib-networking,
+  gst_all_1,
+  gtk3,
+  lib,
+  libayatana-appindicator,
+  libx11,
+  libxtst,
+  libsoup_3,
+  nix-update-script,
+  openssl,
+  stdenv,
+  webkitgtk_4_1,
+  wrapGAppsHook3,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "agentero";
+  version = "0.11.4";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchurl {
+    url = "https://github.com/poco-ai/Agentero/releases/download/v${finalAttrs.version}/Agentero_${finalAttrs.version}_amd64.deb";
+    hash = "sha256-Zm5FfCmCn9p94pPjg40PoTAPS66CaQYTy8zxerC0bss=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    dpkg
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    cairo
+    dbus
+    gdk-pixbuf
+    glib
+    glib-networking
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    gtk3
+    libx11
+    libxtst
+    libsoup_3
+    openssl
+    webkitgtk_4_1
+    stdenv.cc.cc.lib
+  ];
+
+  runtimeDependencies = [ libayatana-appindicator ];
+
+  dontUnpack = true;
+  dontStrip = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    dpkg-deb -x "$src" "$out"
+    mv "$out/usr/bin" "$out/bin"
+    mv "$out/usr/lib" "$out/lib"
+    mv "$out/usr/share" "$out/share"
+    rmdir "$out/usr"
+
+    substituteInPlace "$out/share/applications/Agentero.desktop" \
+      --replace-fail 'Exec=agentero' "Exec=$out/bin/agentero"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--use-github-releases" ];
+  };
+
+  meta = {
+    description = "Research workspace for collaboration between people and AI agents";
+    homepage = "https://github.com/poco-ai/Agentero";
+    changelog = "https://github.com/poco-ai/Agentero/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ign1x ];
+    mainProgram = "agentero";
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
