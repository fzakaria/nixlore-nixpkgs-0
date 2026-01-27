From: "Wu, Zhenyu" <wuzhenyu@ustc.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] windows10-theme: init at 3.2.1
Date: Tue, 27 Jan 2026 10:39:41 +0000
Message-ID: <484334.patch.5e7796686b53@nixpkgs.nixlore.dev>
In-Reply-To: <484334@nixpkgs.nixlore.dev>
References: <484334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484334/commits/5e7796686b5344b7ddb48f39f0067e907d6a304d
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/windows10-theme/package.nix | 40 +++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/wi/windows10-theme/package.nix

diff --git a/pkgs/by-name/wi/windows10-theme/package.nix b/pkgs/by-name/wi/windows10-theme/package.nix
new file mode 100644
index 000000000000..bf9f1fc3fe2b
--- /dev/null
+++ b/pkgs/by-name/wi/windows10-theme/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "windows10-theme";
+  version = "3.2.1";
+
+  src = fetchFromGitHub {
+    owner = "B00merang-Project";
+    repo = "Windows-10";
+    rev = "${finalAttrs.version}";
+    hash = "sha256-O8sKYHyr1gX1pQRTTSw/kHREJ5MujbVjmLHJHbrUcRM=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/themes/Windows10
+    find . \
+      ! -path ./README.md \
+      -mindepth 1 -maxdepth 1 \
+      -exec cp -r {} $out/share/themes/Windows10 \;
+
+    runHook postInstall
+  '';
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  meta = {
+    description = "Windows 10 Light theme for Linux (GTK)";
+    homepage = "https://github.com/B00merang-Project/Windows-10";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ Freed-Wu ];
+    platforms = lib.platforms.linux;
+  };
+})
