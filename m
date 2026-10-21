From: "nix-julia" <nix-julia2@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] xray-rules-dat: init at 20261028222509
Date: Wed, 21 Oct 2026 20:17:21 +0000
Message-ID: <576986.patch.5b4d2f4cac40@nixpkgs.nixlore.dev>
In-Reply-To: <576986@nixpkgs.nixlore.dev>
References: <576986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576986/commits/5b4d2f4cac40c0aff43bf48da7bbdeef4bfb6956
X-GitHub-Login: nix-julia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xr/xray-rules-dat/package.nix | 45 ++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/xr/xray-rules-dat/package.nix

diff --git a/pkgs/by-name/xr/xray-rules-dat/package.nix b/pkgs/by-name/xr/xray-rules-dat/package.nix
new file mode 100644
index 000000000000..715833ec6195
--- /dev/null
+++ b/pkgs/by-name/xr/xray-rules-dat/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+  nix-update-script,
+
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "xray-rules-dat";
+  version = "26.10.31";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchzip {
+    # We cannot use Xray-rules-dat releases directly because they are only kept for 7 days.
+    # The architecture doesn't matter since we only use geoip.dat and geosite.dat, so the smallest bundle is chosen.
+    url = "https://github.com/XTLS/Xray-core/releases/download/v${finalAttrs.version}/Xray-openbsd-arm64-v8a.zip";
+    hash = "sha256-3DI6jEb8+LlCK/+PQacX6CqhhfkNVBKH1xR9mY6u88g=";
+    stripRoot = false;
+  };
+
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/xray
+    ln -s ${finalAttrs.src}/geoip.dat $out/share/xray/geoip.dat
+    ln -s ${finalAttrs.src}/geosite.dat $out/share/xray/geosite.dat
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "GeoIP and GeoSite data for Xray";
+    homepage = "https://github.com/XTLS/Xray-rules-dat";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ nix-julia ];
+  };
+})
