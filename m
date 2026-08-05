From: "Tau" <git@alice-carroll.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] olsak-grid: init
Date: Wed, 05 Aug 2026 22:25:13 +0000
Message-ID: <549695.patch.e3f148998e80@nixpkgs.nixlore.dev>
In-Reply-To: <549695@nixpkgs.nixlore.dev>
References: <549695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549695/commits/e3f148998e808b6b23e0f21447d504ba7a229a41
X-GitHub-Login: magistau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/olsak-grid/package.nix | 43 ++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/ol/olsak-grid/package.nix

diff --git a/pkgs/by-name/ol/olsak-grid/package.nix b/pkgs/by-name/ol/olsak-grid/package.nix
new file mode 100644
index 000000000000..f4c9d0adba52
--- /dev/null
+++ b/pkgs/by-name/ol/olsak-grid/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  fetchzip,
+  stdenv,
+}:
+stdenv.mkDerivation {
+  pname = "olsak-grid";
+  version = "1.2";
+  src = fetchzip {
+    url = "https://petr.olsak.net/ftp/olsak/grid/grid.tgz";
+    hash = "sha256-76OxCKYDDP2y/hnH9IuElNVp57B4UE1Kgp0HRlgXZso=";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+    $CC grid.c -o grid -fno-builtin-logf -std=c89
+    runHook postBuild
+  '';
+  installPhase = ''
+    runHook preInstall
+    install -D -m755 grid "$out/bin/grid"
+    runHook postInstall
+  '';
+  installCheckPhase = ''
+    runHook preInstallCheck
+    PATH="$out/bin:$PATH" sh ./testall
+    runHook postInstallCheck
+  '';
+  doInstallCheck = true;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Nonogram solver";
+    homepage = "https://www.olsak.net/grid.html";
+    mainProgram = "grid";
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.all;
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    maintainers = [ lib.maintainers.magistau ];
+  };
+}
