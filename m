From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pdfjs: init at 6.3.289
Date: Fri, 11 Sep 2026 17:35:39 +0000
Message-ID: <562350.patch.19dfffa7e281@nixpkgs.nixlore.dev>
In-Reply-To: <562350@nixpkgs.nixlore.dev>
References: <562350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562350/commits/19dfffa7e281287e00d8fe017a045174f1bb19d4
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdfjs/package.nix | 37 +++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/pd/pdfjs/package.nix

diff --git a/pkgs/by-name/pd/pdfjs/package.nix b/pkgs/by-name/pd/pdfjs/package.nix
new file mode 100644
index 000000000000..ac8be4748b4a
--- /dev/null
+++ b/pkgs/by-name/pd/pdfjs/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "pdfjs";
+  version = "6.3.289";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchzip {
+    url = "https://github.com/mozilla/pdf.js/releases/download/v${finalAttrs.version}/pdfjs-${finalAttrs.version}-dist.zip";
+    hash = "sha256-v8LoUEOgG8t1Al4vpKrXZ3D4HEDXd4bqRUFqUbN63qk=";
+    stripRoot = false;
+  };
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/share/pdf.js
+    cp -r build web LICENSE $out/share/pdf.js/
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "JavaScript PDF reader and viewer";
+    homepage = "https://mozilla.github.io/pdf.js/";
+    sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ schembriaiden ];
+    platforms = lib.platforms.all;
+  };
+})
