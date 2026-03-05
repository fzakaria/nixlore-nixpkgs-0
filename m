From: "Myles Wirth" <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] calendr: init at 1.20.3
Date: Thu, 05 Mar 2026 20:40:24 +0000
Message-ID: <496982.patch.15b221dacd79@nixpkgs.nixlore.dev>
In-Reply-To: <496982@nixpkgs.nixlore.dev>
References: <496982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496982/commits/15b221dacd799a7bfbadcbb06cf40bbe133b1238
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calendr/package.nix | 37 +++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/ca/calendr/package.nix

diff --git a/pkgs/by-name/ca/calendr/package.nix b/pkgs/by-name/ca/calendr/package.nix
new file mode 100644
index 000000000000..13c074e2446b
--- /dev/null
+++ b/pkgs/by-name/ca/calendr/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchurl,
+  stdenvNoCC,
+  unzip,
+  nix-update-script,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "calendr";
+  version = "1.20.3";
+
+  src = fetchurl {
+    url = "https://github.com/pakerwreah/Calendr/releases/download/v${finalAttrs.version}/Calendr.zip";
+    hash = "sha256-l3ZEYRW4/17+DxrFbKLPGkZ+ce3Ss06yZBYb4VDGd+Y=";
+  };
+
+  nativeBuildInputs = [ unzip ];
+
+  sourceRoot = "Calendr.app";
+
+  installPhase = ''
+    mkdir -p "$out/Applications/Calendr.app"
+    cp -R . "$out/Applications/Calendr.app"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/pakerwreah/Calendr/releases/tag/v${finalAttrs.version}";
+    description = "Menu bar calendar for macOS";
+    homepage = "https://github.com/pakerwreah/Calendr";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ philocalyst ];
+    platforms = lib.platforms.darwin;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
