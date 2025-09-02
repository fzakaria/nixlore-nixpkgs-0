From: "NilaTheDragon" <nilathedragon@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libfrida-core: init at 17.2.17
Date: Tue, 02 Sep 2025 22:53:08 +0000
Message-ID: <439737.patch.8c1980682223@nixpkgs.nixlore.dev>
In-Reply-To: <439737@nixpkgs.nixlore.dev>
References: <439737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439737/commits/8c19806822238ff349fe4d7fdedf64b591bffae1
X-GitHub-Login: nilathedragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libfrida-core/package.nix | 52 +++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/li/libfrida-core/package.nix

diff --git a/pkgs/by-name/li/libfrida-core/package.nix b/pkgs/by-name/li/libfrida-core/package.nix
new file mode 100644
index 000000000000..0d05bcb4a4b6
--- /dev/null
+++ b/pkgs/by-name/li/libfrida-core/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+}:
+let
+  inherit (stdenvNoCC.hostPlatform) system;
+  version = "17.2.17";
+  source =
+    {
+      x86_64-linux = {
+        url = "https://github.com/frida/frida/releases/download/${version}/frida-core-devkit-${version}-linux-x86_64.tar.xz";
+        hash = "sha256-9elOokCY1bxzG2iL4iOODC/7qavwn77a0zOEBpAtT8Q=";
+      };
+      aarch64-linux = {
+        url = "https://github.com/frida/frida/releases/download/${version}/frida-core-devkit-${version}-linux-arm64.tar.xz";
+        hash = "sha256-jk8BKmp3VNvCYK6kgGouFOBECoDaGiWQ8EzZvBwL7cc=";
+      };
+    }
+    .${system} or (throw "Unsupported system: ${system}");
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "libfrida-core";
+  inherit version;
+
+  src = fetchurl {
+    inherit (source) url hash;
+  };
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/include $out/lib
+    tar -xf $src -C .
+    install -Dm755 libfrida-core.a -t $out/lib
+    install -Dm644 frida-core.h -t $out/include
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Frida core library intended for static linking into bindings";
+    homepage = "https://frida.re/";
+    changelog = "https://frida.re/news/";
+    license = lib.licenses.wxWindowsException31;
+    maintainers = with lib.maintainers; [ nilathedragon ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
