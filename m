From: "Pouya Abbassi" <abbassi.pouya@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iran-v2ray-rules: init at 202611251453
Date: Thu, 26 Nov 2026 01:35:16 +0000
Message-ID: <593385.patch.6cd797e6f5ea@nixpkgs.nixlore.dev>
In-Reply-To: <593385@nixpkgs.nixlore.dev>
References: <593385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593385/commits/6cd797e6f5eadb80ae962236aa8690b174e08487
X-GitHub-Login: pouya-abbassi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ir/iran-v2ray-rules/package.nix | 58 ++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/ir/iran-v2ray-rules/package.nix

diff --git a/pkgs/by-name/ir/iran-v2ray-rules/package.nix b/pkgs/by-name/ir/iran-v2ray-rules/package.nix
new file mode 100644
index 000000000000..b10a10085777
--- /dev/null
+++ b/pkgs/by-name/ir/iran-v2ray-rules/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+}:
+
+let
+  pname = "v2ray-iran-geo";
+  version = "202611251453";
+
+  geosite = fetchurl {
+    url = "https://github.com/Chocolate4U/Iran-v2ray-rules/releases/download/${version}/geosite.dat";
+    hash = "sha256-e4AlA46s/omzv4tL7gwn1XaebHjidiec8Jy4EY5QOi4=";
+  };
+
+  geoip = fetchurl {
+    url = "https://github.com/Chocolate4U/Iran-v2ray-rules/releases/download/${version}/geoip.dat";
+    hash = "sha256-/rCoVkXMlU/CzlUXJfcpnek4YFqRH9btkBaYPTsydLM=";
+  };
+
+in
+stdenvNoCC.mkDerivation {
+  inherit
+    pname
+    version
+    geosite
+    geoip
+    ;
+
+  __structuredAttrs = true;
+
+  strictDeps = true;
+
+  dontUnpack = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm644 "$geosite" "$out/share/v2ray/geosite.dat"
+    install -Dm644 "$geoip" "$out/share/v2ray/geoip.dat"
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Iran-specific GeoIP and GeoSite rules for V2Ray";
+    longDescription = ''
+      Iran-specific GeoIP and GeoSite databases maintained by
+      [Chocolate4U](https://github.com/Chocolate4U/Iran-v2ray-rules).
+
+      See the [upstream README](https://github.com/Chocolate4U/Iran-v2ray-rules#readme)
+      for installation instructions and recommended routing rules.
+    '';
+    homepage = "https://github.com/Chocolate4U/Iran-v2ray-rules";
+    platforms = lib.platforms.all;
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ pouya ];
+  };
+}
