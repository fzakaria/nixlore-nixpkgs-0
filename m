From: "Yuqi Huang" <62862318+h-yuqi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] plangothic: init at 2.9.5795
Date: Fri, 21 Aug 2026 03:40:18 +0000
Message-ID: <554912.patch.b80728d6256a@nixpkgs.nixlore.dev>
In-Reply-To: <554912@nixpkgs.nixlore.dev>
References: <554912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554912/commits/b80728d6256ad6f2633b581f3a62912f18dc6a5c
X-GitHub-Login: h-yuqi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plangothic/package.nix | 48 ++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/pl/plangothic/package.nix

diff --git a/pkgs/by-name/pl/plangothic/package.nix b/pkgs/by-name/pl/plangothic/package.nix
new file mode 100644
index 000000000000..35a455eff68e
--- /dev/null
+++ b/pkgs/by-name/pl/plangothic/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+  installFonts,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "plangothic";
+  version = "2.9.5795";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+  dontBuild = true;
+
+  src = fetchzip {
+    url = "https://github.com/Fitzgerald-Porthmouth-Koenigsegg/Plangothic_Project/releases/download/V${finalAttrs.version}/Plangothic-Static-V${finalAttrs.version}.zip";
+    hash = "sha256-jZHiCkhEKnfcW4iIp1RWwX/a8nMnUI7hxQXJS0Bgv8o=";
+    stripRoot = false;
+  };
+
+  nativeBuildInputs = [
+    installFonts
+  ];
+
+  # The Static archive also contains the equivalent TTC collection.
+  # Install only the standalone P1 and P2 TTF files.
+  dontInstallFonts = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    installFont ttf "$out/share/fonts/truetype"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "CJK Unified Ideographs extension font based on Source Han Sans";
+    homepage = "https://github.com/Fitzgerald-Porthmouth-Koenigsegg/Plangothic_Project";
+    changelog = "https://github.com/Fitzgerald-Porthmouth-Koenigsegg/Plangothic_Project/releases/tag/V${finalAttrs.version}";
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [
+      h-yuqi
+    ];
+  };
+})
