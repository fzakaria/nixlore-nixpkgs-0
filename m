From: "Maxim Schuwalow" <maxim.schuwalow@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] macsyzones: init at 3.0.4
Date: Sat, 22 Aug 2026 08:07:01 +0000
Message-ID: <555325.patch.bdb3f37f5345@nixpkgs.nixlore.dev>
In-Reply-To: <555325@nixpkgs.nixlore.dev>
References: <555325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555325/commits/bdb3f37f5345994d8f59c7f15f743a44d73ee74d
X-GitHub-Login: mschuwalow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/macsyzones/package.nix | 45 ++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/ma/macsyzones/package.nix

diff --git a/pkgs/by-name/ma/macsyzones/package.nix b/pkgs/by-name/ma/macsyzones/package.nix
new file mode 100644
index 000000000000..de56ce0b3318
--- /dev/null
+++ b/pkgs/by-name/ma/macsyzones/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  unzip,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "macsyzones";
+  version = "3.0.4";
+
+  src = fetchurl {
+    url = "https://github.com/rohanrhu/MacsyZones/releases/download/v${finalAttrs.version}/MacsyZones.zip";
+    hash = "sha256-owOkhPP597XaNgMe19zhPcYw0wHc4aqFDy4zcgFPbHo=";
+  };
+
+  dontUnpack = true;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [ unzip ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    unzip -d $out/Applications $src
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "FancyZones equivalent for macOS to organize windows into custom snap layouts";
+    homepage = "https://macsyzones.com";
+    changelog = "https://github.com/rohanrhu/MacsyZones/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ mschuwalow ];
+    platforms = lib.platforms.darwin;
+  };
+})
