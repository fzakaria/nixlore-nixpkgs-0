From: "Thomas Halbedl" <halbedl@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dseg: init at 0.46
Date: Fri, 30 Oct 2026 00:33:37 +0000
Message-ID: <580748.patch.46c340c24391@nixpkgs.nixlore.dev>
In-Reply-To: <580748@nixpkgs.nixlore.dev>
References: <580748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580748/commits/46c340c24391e535cda9a49b206b897465baafb6
X-GitHub-Login: thalbedl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seven- and fourteen-segment LCD display font by keshikan.
---
 pkgs/by-name/ds/dseg/package.nix | 39 ++++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/ds/dseg/package.nix

diff --git a/pkgs/by-name/ds/dseg/package.nix b/pkgs/by-name/ds/dseg/package.nix
new file mode 100644
index 000000000000..83b42a048974
--- /dev/null
+++ b/pkgs/by-name/ds/dseg/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+}:
+
+let
+  version = "0.46";
+  assetVersion = lib.replaceStrings [ "." ] [ "" ] version;
+in
+stdenvNoCC.mkDerivation {
+  pname = "dseg";
+  inherit version;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchzip {
+    url = "https://github.com/keshikan/DSEG/releases/download/v${version}/fonts-DSEG_v${assetVersion}.zip";
+    hash = "sha256-subUn6ZCtzXQZXvmwVBUkOvD47m3zgZ9EFOTC1Vyc0k=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D -m444 -t $out/share/fonts/truetype */*.ttf
+    install -D -m444 -t $out/share/doc/dseg DSEG-LICENSE.txt README.md
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Font family that imitates seven- and fourteen-segment LCD displays";
+    homepage = "https://www.keshikan.net/fonts-e.html";
+    license = lib.licenses.ofl;
+    maintainers = with lib.maintainers; [ thalbedl ];
+    platforms = lib.platforms.all;
+  };
+}
