From: "xrelkd" <46590321+xrelkd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lxgw-neoxihei-code: init at 1.304
Date: Sat, 18 Jul 2026 19:41:09 +0000
Message-ID: <543305.patch.971514e3b66d@nixpkgs.nixlore.dev>
In-Reply-To: <543305@nixpkgs.nixlore.dev>
References: <543305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543305/commits/971514e3b66df9084059ca93ebfaa31137c922be
X-GitHub-Login: xrelkd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/lx/lxgw-neoxihei-code/package.nix | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/lx/lxgw-neoxihei-code/package.nix

diff --git a/pkgs/by-name/lx/lxgw-neoxihei-code/package.nix b/pkgs/by-name/lx/lxgw-neoxihei-code/package.nix
new file mode 100644
index 000000000000..29993835447f
--- /dev/null
+++ b/pkgs/by-name/lx/lxgw-neoxihei-code/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  fetchurl,
+  stdenvNoCC,
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "lxgw-neoxihei-code";
+  version = "1.304";
+
+  src = fetchurl {
+    url = "https://github.com/lxgw/NeoXiHei-Code/releases/download/v${version}/NeoXiHeiCode-Regular.ttf";
+    hash = "sha256-zp7UFoPonjB75qPi0CQ0VNq5m4ULWfVo6+GxADUx6tE=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 $src $out/share/fonts/truetype/NeoXiHeiCode-Regular.ttf
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Programming font combining LXGW NeoXiHei and M+ monospace (derived from Migu 1M)";
+    homepage = "https://github.com/lxgw/NeoXiHei-Code";
+    license = lib.licenses.ipa;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ xrelkd ];
+  };
+}
