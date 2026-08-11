From: "Maxim Moskalets" <Maxim.Moskalets@kaspersky.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] 3x-ui: init at 3.6.0
Date: Tue, 11 Aug 2026 22:40:13 +0000
Message-ID: <551655.patch.99de40f75950@nixpkgs.nixlore.dev>
In-Reply-To: <551655@nixpkgs.nixlore.dev>
References: <551655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551655/commits/99de40f759503930bfc5c184b57470e6726c14e1
X-GitHub-Login: maxmosk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_3/_3x-ui/package.nix | 53 ++++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/_3/_3x-ui/package.nix

diff --git a/pkgs/by-name/_3/_3x-ui/package.nix b/pkgs/by-name/_3/_3x-ui/package.nix
new file mode 100644
index 000000000000..4f77b983a340
--- /dev/null
+++ b/pkgs/by-name/_3/_3x-ui/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  buildNpmPackage,
+}:
+let
+  version = "3.6.0";
+
+  src = fetchFromGitHub {
+    owner = "MHSanaei";
+    repo = "3x-ui";
+    tag = "v${version}";
+    hash = "sha256-RZYerYLOOSlWSULwMF1JnY6S0FImzN5SDX/Y+FJnvvg=";
+  };
+
+  frontend = buildNpmPackage {
+    pname = "3x-ui-frontend";
+    inherit version;
+
+    src = "${src}/frontend";
+
+    npmDepsHash = "sha256-95+XlMIyJHu1OHE+2X+RyvJeKVUGcMvgXIdeFhCiBl0=";
+
+    preBuild = ''
+      mkdir -p ../internal/web/
+      cp -r ${src}/internal/web/translation ../internal/web/translation
+    '';
+
+    installPhase = ''
+      cp -r ../internal/web/dist $out/
+    '';
+  };
+in
+buildGoModule {
+  pname = "3x-ui";
+  inherit version src;
+  vendorHash = "sha256-WP8WYdVdleBTXYiHc7Kc9/EMzyVp/HKNc7ewzpg2o1M=";
+
+  __structuredAttrs = true;
+
+  preBuild = ''
+    cp -r ${frontend} internal/web/dist
+  '';
+
+  meta = with lib; {
+    description = "Xray panel supporting multi-protocol multi-user";
+    homepage = "https://github.com/MHSanaei/3x-ui";
+    license = licenses.gpl3Only;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.maxmosk ];
+  };
+}
