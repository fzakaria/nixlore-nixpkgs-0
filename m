From: "Josef Hofer" <josef.hofer@1und1.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mist: init at version 0.30
Date: Wed, 24 Sep 2025 10:51:39 +0000
Message-ID: <445764.patch.a838fe309219@nixpkgs.nixlore.dev>
In-Reply-To: <445764@nixpkgs.nixlore.dev>
References: <445764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445764/commits/a838fe3092194ef36327caafcbb09c0d12f8aa05
X-GitHub-Login: ojsef39
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mist/package.nix | 43 ++++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/mi/mist/package.nix

diff --git a/pkgs/by-name/mi/mist/package.nix b/pkgs/by-name/mi/mist/package.nix
new file mode 100644
index 000000000000..e35008d124ee
--- /dev/null
+++ b/pkgs/by-name/mi/mist/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  undmg,
+  nix-update-script,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "mist";
+  version = "0.30";
+
+  src = fetchurl {
+    url = "https://github.com/ninxsoft/Mist/releases/download/v${finalAttrs.version}/Mist.${finalAttrs.version}.dmg";
+    hash = "sha256-J3Oxtw+yFV2Mpzqc6NqPPJR76r0DwywJdAU1FSvbYKE=";
+  };
+
+  sourceRoot = ".";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [ undmg ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/Applications"
+    cp -r *.app "$out/Applications"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Utility that automatically downloads macOS firmwares and installers";
+    homepage = "https://github.com/ninxsoft/Mist";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ojsef39 ];
+    platforms = lib.platforms.darwin;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
