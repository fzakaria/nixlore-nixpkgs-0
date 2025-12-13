From: "user" <email@generic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Add Hatsune Miku cursor package
Date: Sat, 13 Dec 2025 05:10:04 +0000
Message-ID: <470354.patch.ede5d9d6074a@nixpkgs.nixlore.dev>
In-Reply-To: <470354@nixpkgs.nixlore.dev>
References: <470354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470354/commits/ede5d9d6074ae0988aa30c0ca4d8a2bbd5ab5828
X-GitHub-Login: UndefProphet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                               | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/ha/hatsune-miku-windows-linux-cursors/package.nix

diff --git a/pkgs/by-name/ha/hatsune-miku-windows-linux-cursors/package.nix b/pkgs/by-name/ha/hatsune-miku-windows-linux-cursors/package.nix
new file mode 100644
index 000000000000..81bb84da553e
--- /dev/null
+++ b/pkgs/by-name/ha/hatsune-miku-windows-linux-cursors/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "hatsune-miku-windows-linux-cursors";
+  version = "1.2.6";
+
+  src = fetchurl {
+    url = "https://github.com/supermariofps/hatsune-miku-windows-linux-cursors/releases/download/${finalAttrs.version}/miku-cursor-linux.tar.xz";
+    hash = "sha256-ahPuw5KJN1dbw1Q1QQ8nZBDImSRdDKmMf54cwj8fJok=";
+  };
+
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/share/icons
+    tar -xvf $src -C $out/share/icons/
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
+    maintainers = [ lib.maintainers.civilterrorist ];
+  };
+})
