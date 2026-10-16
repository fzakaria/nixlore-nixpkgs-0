From: =?utf-8?q?O=C4=9Fuzhan_=C3=96zkaya?= <ozkaya.ogzhn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] host-grotesk: init at 1.002
Date: Fri, 16 Oct 2026 15:06:02 +0000
Message-ID: <574868.patch.cebd470f11bc@nixpkgs.nixlore.dev>
In-Reply-To: <574868@nixpkgs.nixlore.dev>
References: <574868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574868/commits/cebd470f11bca210e0866424353871204c94c572
X-GitHub-Login: ozozka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/host-grotesk/package.nix | 31 ++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/ho/host-grotesk/package.nix

diff --git a/pkgs/by-name/ho/host-grotesk/package.nix b/pkgs/by-name/ho/host-grotesk/package.nix
new file mode 100644
index 000000000000..c9e659d4497e
--- /dev/null
+++ b/pkgs/by-name/ho/host-grotesk/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+  installFonts,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "host-grotesk";
+  version = "1.002";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchzip {
+    url = "https://github.com/Element-Type/HostGrotesk/releases/download/${finalAttrs.version}/HostGrotesk-${finalAttrs.version}.zip";
+    stripRoot = false;
+    hash = "sha256-xLgIE48TSH5DfjhlUBimEWazSy+vPh1yAxFVUeBwgjI=";
+  };
+
+  nativeBuildInputs = [ installFonts ];
+  dontInstallWebfonts = true;
+
+  meta = {
+    homepage = "https://github.com/Element-Type/HostGrotesk";
+    description = "Uniwidth sans-serif typeface based on Poppins";
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ ozozka ];
+  };
+})
