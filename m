From: "Manuel Stahl" <thymythos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] xwiki: init at 18.0.1
Date: Wed, 18 Feb 2026 23:32:38 +0000
Message-ID: <491912.patch.52b4141b7e39@nixpkgs.nixlore.dev>
In-Reply-To: <491912@nixpkgs.nixlore.dev>
References: <491912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491912/commits/52b4141b7e39c9788f85cf1eff2dba8a34053feb
X-GitHub-Login: ThyMYthOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xw/xwiki/package.nix | 32 +++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/xw/xwiki/package.nix

diff --git a/pkgs/by-name/xw/xwiki/package.nix b/pkgs/by-name/xw/xwiki/package.nix
new file mode 100644
index 000000000000..733ae38e450a
--- /dev/null
+++ b/pkgs/by-name/xw/xwiki/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "xwiki";
+  version = "18.0.1";
+
+  src = fetchurl {
+    url = "https://maven.xwiki.org/releases/org/xwiki/platform/xwiki-platform-distribution-war/${finalAttrs.version}/xwiki-platform-distribution-war-${finalAttrs.version}.war";
+    hash = "sha256-HDfuurGGuy6EQdjvLceyDi2lP5dnYnIFqI/SzbUDYeE=";
+  };
+
+  buildCommand = ''
+    mkdir -p "$out"/webapps/
+    ln -s ${finalAttrs.src} "$out"/webapps/xwiki-${finalAttrs.version}.war
+  '';
+
+  meta = {
+    homepage = "https://www.xwiki.org/";
+    license = lib.licenses.lgpl21Plus;
+    description = "Enterprise wiki package as a WAR archive";
+    changelog = "https://www.xwiki.org/xwiki/bin/view/ReleaseNotes/Data/XWiki/${finalAttrs.version}/";
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+    maintainers = with lib.maintainers; [
+      ThyMYthOS
+    ];
+    platforms = lib.platforms.unix;
+  };
+})
