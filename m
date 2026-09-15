From: "Ali Heydari" <aliheidary1381@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] multios-usb: init at 0.14.2
Date: Tue, 15 Sep 2026 00:32:08 +0000
Message-ID: <563389.patch.9b14065994e2@nixpkgs.nixlore.dev>
In-Reply-To: <563389@nixpkgs.nixlore.dev>
References: <563389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563389/commits/9b14065994e27aca5fd330898e277b28f8d2fb2c
X-GitHub-Login: aliheidary1381
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/multios-usb/package.nix | 83 +++++++++++++++++++++++++
 1 file changed, 83 insertions(+)
 create mode 100644 pkgs/by-name/mu/multios-usb/package.nix

diff --git a/pkgs/by-name/mu/multios-usb/package.nix b/pkgs/by-name/mu/multios-usb/package.nix
new file mode 100644
index 000000000000..b5ec17b8b6ff
--- /dev/null
+++ b/pkgs/by-name/mu/multios-usb/package.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  makeWrapper,
+  bash,
+  coreutils,
+  gnutar,
+  xz,
+  gptfdisk,
+  util-linux,
+  exfatprogs,
+  dosfstools,
+  gnugrep,
+  gnused,
+  rsync,
+  e2fsprogs,
+  ntfs3g,
+  nix-update-script,
+}:
+
+let
+  runtimeDeps = [
+    bash
+    coreutils
+    gnutar
+    xz
+    gptfdisk
+    util-linux
+    exfatprogs
+    dosfstools
+    gnugrep
+    gnused
+    rsync
+    e2fsprogs
+    ntfs3g
+  ];
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "multios-usb";
+  version = "0.14.2";
+
+  src = fetchFromGitHub {
+    owner = "Mexit";
+    repo = "MultiOS-USB";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-iUlb7mb98rDqgIVcUJGgxUIpAeSQ90pVhukIYUc0P0Q=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  buildInputs = [ bash ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/multios-usb $out/bin
+    cp -r . $out/share/multios-usb
+    chmod +x $out/share/multios-usb/multios-usb.sh
+
+    makeWrapper $out/share/multios-usb/multios-usb.sh $out/bin/multios-usb \
+      --chdir $out/share/multios-usb \
+      --prefix PATH : ${lib.makeBinPath runtimeDeps}
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Boot operating systems directly from ISO/WIM images";
+    homepage = "https://github.com/Mexit/MultiOS-USB";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ aliheidary1381 ];
+    platforms = lib.platforms.linux;
+    mainProgram = "multios-usb";
+  };
+})
