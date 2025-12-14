From: "Prophet" <206461177+UndefinedProphet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hatsune-miku-windows-linux-cursors: init at 1.2.6
Date: Sun, 14 Dec 2025 23:46:22 +0000
Message-ID: <470876.patch.8668bd5e7407@nixpkgs.nixlore.dev>
In-Reply-To: <470876@nixpkgs.nixlore.dev>
References: <470876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470876/commits/8668bd5e7407009df09e00f620b14bd12d304f15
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
index 000000000000..37c41dc6695c
--- /dev/null
+++ b/pkgs/by-name/ha/hatsune-miku-windows-linux-cursors/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "hatsune-miku-windows-linux-cursors";
+  version = "1.2.6";
+
+  src = fetchFromGitHub {
+    owner = "supermariofps";
+    repo = "hatsune-miku-windows-linux-cursors";
+    rev = "471ff88156e9a3dc8542d23e8cae4e1c9de6e732";
+    hash = "sha256-HCHo4GwWLvjjnKWNiHb156Z+NQqliqLX1T1qNxMEMfE=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/share/icons
+    cp -r $src/miku-cursor-linux $out/share/icons/
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Hatsune Miku cursor theme";
+    homepage = "https://github.com/supermariofps/hatsune-miku-windows-linux-cursors";
+    license = lib.licenses.unfreeRedistributable;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.undefinedprophet ];
+  };
+})
