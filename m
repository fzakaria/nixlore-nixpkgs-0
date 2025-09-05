From: "zDyant" <dyant@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vision-cursor: init at 1.0
Date: Fri, 05 Sep 2025 23:23:04 +0000
Message-ID: <440541.patch.1a77e2a60926@nixpkgs.nixlore.dev>
In-Reply-To: <440541@nixpkgs.nixlore.dev>
References: <440541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440541/commits/1a77e2a6092648a26d65212af50b7b29a887b0c8
X-GitHub-Login: zDyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vision-cursor/package.nix | 42 +++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/vi/vision-cursor/package.nix

diff --git a/pkgs/by-name/vi/vision-cursor/package.nix b/pkgs/by-name/vi/vision-cursor/package.nix
new file mode 100644
index 000000000000..96fd01b65ab7
--- /dev/null
+++ b/pkgs/by-name/vi/vision-cursor/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "vision-cursor";
+  version = "1.0";
+
+  srcs = [
+    (fetchurl {
+      url = "https://github.com/zDyant/Vision-Cursor/releases/download/v${finalAttrs.version}/Vision-Black-Linux.tar.gz";
+      hash = "sha256-Mgz00DxJ4g6JCu5D1V/O507pJN9iEGw37SzFHAc9tVY=";
+    })
+    (fetchurl {
+      url = "https://github.com/zDyant/Vision-Cursor/releases/download/v${finalAttrs.version}/Vision-White-Linux.tar.gz";
+      hash = "sha256-IYwWAyiNjosGxC5vddvnfGwtVghWOoCl0hXqxVsKDh4=";
+    })
+
+  ];
+
+  sourceRoot = ".";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/icons
+    cp -R Vision-Black $out/share/icons/
+    cp -R Vision-White $out/share/icons/
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Clean cursor inspired by Windows 11 style";
+    homepage = "https://github.com/zDyant/Vision-Cursor";
+    downloadPage = "https://github.com/zDyant/Vision-Cursor/releases";
+    license = licenses.cc-by-nc-nd-40;
+    maintainers = with maintainers; [ zdyant ];
+  };
+})
