From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailscale-gui: init at 1.92.3
Date: Mon, 26 Jan 2026 08:56:07 +0000
Message-ID: <483910.patch.98e983708328@nixpkgs.nixlore.dev>
In-Reply-To: <483910@nixpkgs.nixlore.dev>
References: <483910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483910/commits/98e983708328f7f51096ee61d6f70f3afe20a81e
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tailscale-gui/package.nix | 51 +++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/ta/tailscale-gui/package.nix

diff --git a/pkgs/by-name/ta/tailscale-gui/package.nix b/pkgs/by-name/ta/tailscale-gui/package.nix
new file mode 100644
index 000000000000..214d6a6d3137
--- /dev/null
+++ b/pkgs/by-name/ta/tailscale-gui/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  xar,
+  cpio,
+  pbzx,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "tailscale-gui";
+  version = "1.92.3";
+
+  src = fetchurl {
+    url = "https://pkgs.tailscale.com/stable/Tailscale-${finalAttrs.version}-macos.pkg";
+    hash = "sha256-K5tJHyFhqnxV4KHzr7YOHRoH33vk+dq+EVWyUo88nuI=";
+  };
+
+  dontUnpack = true;
+
+  nativeBuildInputs = [
+    xar
+    cpio
+    pbzx
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    xar -xf $src
+    cd Distribution.pkg
+    pbzx -n Payload | cpio -i
+
+    mkdir -p $out/Applications/Tailscale.app
+    mkdir -p $out/bin
+
+    cp -R Contents $out/Applications/Tailscale.app/
+    ln -s "$out/Applications/Tailscale.app/Contents/MacOS/Tailscale" "$out/bin/tailscale"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Tailscale GUI client for macOS";
+    homepage = "https://tailscale.com";
+    changelog = "https://tailscale.com/changelog#client";
+    license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ anish ];
+    platforms = lib.platforms.darwin;
+  };
+})
