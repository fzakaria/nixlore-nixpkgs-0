From: "FlameFlag" <57304299+FlameFlag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mediamate: init at 3.8.2-316
Date: Thu, 02 Oct 2025 10:44:56 +0000
Message-ID: <447969.patch.b54f9a82c3e1@nixpkgs.nixlore.dev>
In-Reply-To: <447969@nixpkgs.nixlore.dev>
References: <447969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447969/commits/b54f9a82c3e1172f594f79a505ccb1f189a69daf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b32b86d7917242b550a4885e7586a273d3541c3a)
---
 pkgs/by-name/me/mediamate/package.nix | 43 +++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/me/mediamate/package.nix

diff --git a/pkgs/by-name/me/mediamate/package.nix b/pkgs/by-name/me/mediamate/package.nix
new file mode 100644
index 000000000000..e8d88b09d0aa
--- /dev/null
+++ b/pkgs/by-name/me/mediamate/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  nix-update-script,
+  unzip,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "mediamate";
+  version = "3.8.2_316";
+
+  src = fetchurl {
+    url = "https://github.com/Wouter01/MediaMate-Releases/releases/download/v${finalAttrs.version}/MediaMate_v${
+      lib.strings.replaceStrings [ "_" ] [ "-" ] finalAttrs.version
+    }.zip";
+    hash = "sha256-O+V7x0AJBgsPL7clEpQYvvE38/0IxyN8J4tptxCmgo0=";
+  };
+
+  sourceRoot = ".";
+
+  nativeBuildInputs = [ unzip ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    cp -r *.app $out/Applications
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "New, fresh visuals for changing your volume, brightness and now playing media";
+    homepage = "https://wouter01.github.io/MediaMate/";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ FlameFlag ];
+    platforms = lib.platforms.darwin;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
