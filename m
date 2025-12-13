From: "user" <email@generic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] Add Hatsune Miku curosor package
Date: Sat, 13 Dec 2025 01:23:57 +0000
Message-ID: <470318.patch.826fc23a59d0@nixpkgs.nixlore.dev>
In-Reply-To: <470318@nixpkgs.nixlore.dev>
References: <470318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470318/commits/826fc23a59d068058632b267e1bf22cd07ee8a2a
X-GitHub-Login: UndefProphet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ha/hatsune-miku-linux-cursors/package.nix | 38 +++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/ha/hatsune-miku-linux-cursors/package.nix

diff --git a/pkgs/by-name/ha/hatsune-miku-linux-cursors/package.nix b/pkgs/by-name/ha/hatsune-miku-linux-cursors/package.nix
new file mode 100644
index 000000000000..1136e8f25bb3
--- /dev/null
+++ b/pkgs/by-name/ha/hatsune-miku-linux-cursors/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "hatsune-miku-cursors";
+  version = "1.2.6";
+
+  src = fetchurl {
+    url = "https://github.com/supermariofps/hatsune-miku-windows-linux-cursors/releases/download/${finalAttrs.version}/miku-cursor-linux.tar.xz";
+    hash = "sha256-ahPuw5KJN1dbw1Q1QQ8nZBDImSRdDKmMf54cwj8fJok=";
+  };
+
+  sourceRoot = ".";
+
+  unpackPhase = ''
+    tar -xvf $src
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/share/icons
+    cp -r ./miku-cursor-linux $out/share/icons
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Hatsune Miku cursor theme.";
+    homepage = "https://github.com/supermariofps/hatsune-miku-windows-linux-cursors";
+    license = lib.licenses.unlicense;
+    platforms = lib.platforms.linux;
+  };
+})
\ No newline at end of file
