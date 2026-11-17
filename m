From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] allo: init at 1.0
Date: Tue, 17 Nov 2026 11:23:20 +0000
Message-ID: <589470.patch.4bb7b059cb1a@nixpkgs.nixlore.dev>
In-Reply-To: <589470@nixpkgs.nixlore.dev>
References: <589470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589470/commits/4bb7b059cb1aeab6d7f0c4a6f2209e3e617cd798
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/allo/package.nix | 65 ++++++++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/al/allo/package.nix

diff --git a/pkgs/by-name/al/allo/package.nix b/pkgs/by-name/al/allo/package.nix
new file mode 100644
index 000000000000..0dc6fa6f1443
--- /dev/null
+++ b/pkgs/by-name/al/allo/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  installFonts,
+  python3,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "allo";
+  version = "1.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  outputs = [
+    "out"
+    "webfont"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "joshpuckett";
+    repo = "allo";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-tee0/qkKbD5S4pHHiuHv0sZAADy4xXdWKXM6O4lTATY=";
+  };
+
+  postPatch = ''
+    rm -rf fonts
+  '';
+
+  nativeBuildInputs = [
+    installFonts
+    (python3.withPackages (
+      ps: with ps; [
+        afdko
+        brotli
+        cffsubr
+        fonttools
+        ufo2ft
+        ufolib2
+        zopfli
+      ]
+    ))
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    python3 build.py
+
+    runHook postBuild
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Friendly sans-serif typeface optimized for screens and interfaces";
+    homepage = "https://allo.joshpuckett.me";
+    license = lib.licenses.ofl;
+    maintainers = with lib.maintainers; [ moraxyc ];
+    platforms = lib.platforms.all;
+  };
+})
