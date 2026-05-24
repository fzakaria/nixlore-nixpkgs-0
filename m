From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] seahub: init frontend
Date: Sun, 24 May 2026 00:15:23 +0000
Message-ID: <523494.patch.e7348c2bf98a@nixpkgs.nixlore.dev>
In-Reply-To: <523494@nixpkgs.nixlore.dev>
References: <523494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523494/commits/e7348c2bf98a6f899ef6997a4e56910054072631
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6-luna)
---
 pkgs/by-name/se/seahub/seahub-frontend.nix | 46 ++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/se/seahub/seahub-frontend.nix

diff --git a/pkgs/by-name/se/seahub/seahub-frontend.nix b/pkgs/by-name/se/seahub/seahub-frontend.nix
new file mode 100644
index 000000000000..85e86e4beade
--- /dev/null
+++ b/pkgs/by-name/se/seahub/seahub-frontend.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildNpmPackage,
+  nodejs,
+  version,
+  src,
+}:
+
+buildNpmPackage {
+  pname = "seahub-frontend";
+  inherit version src nodejs;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  sourceRoot = "${src.name}/frontend";
+
+  npmDepsHash = "sha256-B6hm2x9Z+YiN7+GCbKBQYyAgeZG5DuuVphTk6DAyfzA=";
+
+  # sass-loader is present without a pinned sass compiler, so peer-dependency
+  # resolution is not clean
+  npmFlags = [ "--legacy-peer-deps" ];
+
+  npmBuildScript = "build";
+
+  env.NODE_OPTIONS = "--max-old-space-size=4096 --openssl-legacy-provider";
+
+  installPhase = ''
+    runHook preInstall
+
+    # SPA and Bundle manifest
+    mkdir -p $out
+    cp -r build/frontend $out/frontend
+    cp webpack-stats.pro.json $out/webpack-stats.pro.json
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Prebuilt web frontend assets for Seahub";
+    homepage = "https://github.com/haiwen/seahub";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ philocalyst ];
+    platforms = lib.platforms.all;
+  };
+}
