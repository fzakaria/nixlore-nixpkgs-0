From: "Michael Hoang" <enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastmail-desktop: init at 1.0.0
Date: Mon, 13 Oct 2025 09:59:55 +0000
Message-ID: <451623.patch.9d049ff28eb0@nixpkgs.nixlore.dev>
In-Reply-To: <451623@nixpkgs.nixlore.dev>
References: <451623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451623/commits/9d049ff28eb014ae2b5e758fa1ae52b589613420
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fastmail-desktop/package.nix | 34 ++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/fa/fastmail-desktop/package.nix

diff --git a/pkgs/by-name/fa/fastmail-desktop/package.nix b/pkgs/by-name/fa/fastmail-desktop/package.nix
new file mode 100644
index 000000000000..5e0bb16ac1dc
--- /dev/null
+++ b/pkgs/by-name/fa/fastmail-desktop/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "fastmail-desktop";
+  version = "1.0.0";
+
+  src = fetchzip {
+    url = "https://dl.fastmailcdn.com/desktop/production/mac/arm64/Fastmail-${finalAttrs.version}-arm64-mac.zip";
+    hash = "sha256-wIWU0F08wEQeLjbZz2LqahfyeOfowC+dDQkeMZI6gbk=";
+    stripRoot = false;
+  };
+
+  installPhase = ''
+    mkdir -p $out/Applications
+    cp -R Fastmail.app $out/Applications/
+  '';
+
+  dontBuild = true;
+
+  # Fastmail is notarized
+  dontFixup = true;
+
+  meta = {
+    description = "Dedicated desktop app for Fastmail";
+    homepage = "https://www.fastmail.com/blog/desktop-app/";
+    license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = [ lib.maintainers.Enzime ];
+    platforms = [ "aarch64-darwin" ];
+  };
+})
