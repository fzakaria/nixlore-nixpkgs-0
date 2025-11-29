From: "Hleb Shauchenka" <me@marleb.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mac-mouse-fix: init at 3.0.8
Date: Sat, 29 Nov 2025 15:35:04 +0000
Message-ID: <466291.patch.4b9bce8b86d5@nixpkgs.nixlore.dev>
In-Reply-To: <466291@nixpkgs.nixlore.dev>
References: <466291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466291/commits/4b9bce8b86d52dd00d2837df415570db51386cd4
X-GitHub-Login: shgew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mac-mouse-fix/package.nix | 42 +++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/ma/mac-mouse-fix/package.nix

diff --git a/pkgs/by-name/ma/mac-mouse-fix/package.nix b/pkgs/by-name/ma/mac-mouse-fix/package.nix
new file mode 100644
index 000000000000..c986bd8940f9
--- /dev/null
+++ b/pkgs/by-name/ma/mac-mouse-fix/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "mac-mouse-fix";
+  version = "3.0.8";
+
+  src = fetchzip {
+    url = "https://github.com/noah-nuebling/mac-mouse-fix/releases/download/${finalAttrs.version}/MacMouseFixApp.zip";
+    hash = "sha256-yqOxnhrceYoT46KGpk+nzFTgwOCtL9hGpu/ifUO0E6A=";
+    stripRoot = false;
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    cp -R "Mac Mouse Fix.app" "$out/Applications/"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Make your mouse better on macOS with smooth scrolling, gestures, and customizable buttons";
+    homepage = "https://noah-nuebling.github.io/mac-mouse-fix-website";
+    changelog = "https://github.com/noah-nuebling/mac-mouse-fix/releases/tag/${finalAttrs.version}";
+    # Custom license based on MIT/DBAD. Restricts commercial redistribution of
+    # compiled binaries and requires keeping monetization systems intact.
+    # Not OSI/FSF "free" due to commercial redistribution restrictions.
+    license = {
+      fullName = "MMF License";
+      url = "https://github.com/noah-nuebling/mac-mouse-fix/blob/${finalAttrs.version}/License";
+      free = false;
+    };
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ shgew ];
+    platforms = lib.platforms.darwin;
+    mainProgram = "Mac Mouse Fix";
+  };
+})
