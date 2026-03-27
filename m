From: "0-don" <don.cryptus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] clippy-clipboard: init at 1.5.8
Date: Fri, 27 Mar 2026 22:38:18 +0000
Message-ID: <504239.patch.5c6abbf4792b@nixpkgs.nixlore.dev>
In-Reply-To: <504239@nixpkgs.nixlore.dev>
References: <504239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504239/commits/5c6abbf4792b3848366dada1d21c05737cc4b4af
X-GitHub-Login: 0-don
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Clipboard manager built with Rust and TypeScript using Tauri.
---
 maintainers/maintainer-list.nix              |  5 ++
 pkgs/by-name/cl/clippy-clipboard/package.nix | 60 ++++++++++++++++++++
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/cl/clippy-clipboard/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 79912e3c2ab9..07f8000634c2 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -69,6 +69,11 @@
     github = "0b11stan";
     githubId = 27831931;
   };
+  _0don = {
+    name = "Don";
+    github = "0-don";
+    githubId = 70039285;
+  };
   _0david0mp = {
     email = "davidmrpr@proton.me";
     github = "0david0mp";
diff --git a/pkgs/by-name/cl/clippy-clipboard/package.nix b/pkgs/by-name/cl/clippy-clipboard/package.nix
new file mode 100644
index 000000000000..64cab7eb5b44
--- /dev/null
+++ b/pkgs/by-name/cl/clippy-clipboard/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  dpkg,
+  autoPatchelfHook,
+  wrapGAppsHook3,
+  webkitgtk_4_1,
+  gtk3,
+  libayatana-appindicator,
+  openssl,
+  glib-networking,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "clippy-clipboard";
+  version = "1.5.8";
+
+  src = fetchurl {
+    url = "https://github.com/0-don/clippy/releases/download/v${version}/clippy_${version}_amd64.deb";
+    hash = "sha256-w0E2MCpI1ZaMvYKkkPiISAzHjDrILUkUXL58Clesv4I=";
+  };
+
+  nativeBuildInputs = [
+    dpkg
+    autoPatchelfHook
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    webkitgtk_4_1
+    gtk3
+    libayatana-appindicator
+    openssl
+    glib-networking
+  ];
+
+  unpackPhase = ''
+    dpkg-deb -x $src .
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp -r usr/* $out/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Clipboard manager built with Rust and TypeScript";
+    homepage = "https://github.com/0-don/clippy";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ _0don ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "clippy";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+}
