From: =?utf-8?q?Marcell_T=C3=B3th?= <elfenermarcell@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _7-segment-font: init at 3.0-unstable-2025-06-03
Date: Sat, 22 Nov 2025 21:39:30 +0000
Message-ID: <464110.patch.784a7d8ad896@nixpkgs.nixlore.dev>
In-Reply-To: <464110@nixpkgs.nixlore.dev>
References: <464110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464110/commits/784a7d8ad896dcd1f90b788340d7a3ce4aef245d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 45422b8ec1d2bf98ba83275d8fcdefc71a7ac148)
---
 pkgs/by-name/_7/_7-segment-font/package.nix | 38 +++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/_7/_7-segment-font/package.nix

diff --git a/pkgs/by-name/_7/_7-segment-font/package.nix b/pkgs/by-name/_7/_7-segment-font/package.nix
new file mode 100644
index 000000000000..0d039af7c020
--- /dev/null
+++ b/pkgs/by-name/_7/_7-segment-font/package.nix
@@ -0,0 +1,38 @@
+{
+  stdenvNoCC,
+  fetchurl,
+  lib,
+}:
+stdenvNoCC.mkDerivation {
+  pname = "7-segment-font";
+  version = "3.0-unstable-2025-06-03";
+
+  src = fetchurl {
+    url = "https://torinak.com/font/7segment.ttf";
+    hash = "sha256-zIjaEGDLR9ad192GH9pIU6/A3ZGAuR0oF3ZB3Ew3Xbs=";
+  };
+
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm444 "$src" "$out/share/fonts/truetype/7segment.ttf"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Font that imitates classic seven-segment LCD and LED displays";
+    longDescription = ''
+      A font that imitates classic seven-segment LCD and LED displays.
+      Beside digits, it contains Latin letters and some symbols constructed from segments,
+      with separate dot and colon as used in calculators and digital clocks.
+    '';
+    homepage = "https://torinak.com/font/7-segment";
+    downloadPage = "https://torinak.com/font/7-segment";
+    license = lib.licenses.ofl;
+    maintainers = with lib.maintainers; [ elfenermarcell ];
+    platforms = lib.platforms.all;
+  };
+}
