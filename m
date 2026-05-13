From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.xiaomi-vacuum-map-card: init at 2.3.2
Date: Wed, 13 May 2026 04:34:18 +0000
Message-ID: <519640.patch.695526965282@nixpkgs.nixlore.dev>
In-Reply-To: <519640@nixpkgs.nixlore.dev>
References: <519640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519640/commits/6955269652823c379b7ad89deab4f6ca430c9bfb
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../xiaomi-vacuum-map-card/package.nix        | 46 +++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/xiaomi-vacuum-map-card/package.nix

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/xiaomi-vacuum-map-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/xiaomi-vacuum-map-card/package.nix
new file mode 100644
index 000000000000..0f5624aa41b3
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/xiaomi-vacuum-map-card/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage rec {
+  pname = "lovelace-xiaomi-vacuum-map-card";
+  version = "2.3.2";
+
+  src = fetchFromGitHub {
+    owner = "PiotrMachowski";
+    repo = "lovelace-xiaomi-vacuum-map-card";
+    tag = "v${version}";
+    hash = "sha256-3329L+2Su2XvrKQIKa5btJz3CQWgS+c8qHD/9vxuEbM=";
+  };
+
+  npmDepsHash = "sha256-vLxmzqDSmB+6VKjiwG5WH9FUvn0NlVHo9TBmbx5UkG0=";
+
+  # rollup-plugin-typescript2 tries to require tslib/package.json, but the
+  # bundled tslib 2.1.0 uses the legacy "./": "./" exports subpath pattern that
+  # newer Node no longer honours. Rewrite it to the supported wildcard form.
+  preBuild = ''
+    substituteInPlace node_modules/rollup-plugin-typescript2/node_modules/tslib/package.json \
+      --replace-fail '"./": "./"' '"./*": "./*"'
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    cp dist/xiaomi-vacuum-map-card.js $out
+
+    runHook postInstall
+  '';
+
+  passthru.entrypoint = "xiaomi-vacuum-map-card.js";
+
+  meta = {
+    description = "Interactive map card for map-based vacuums in Home Assistant";
+    homepage = "https://github.com/PiotrMachowski/lovelace-xiaomi-vacuum-map-card";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+    platforms = lib.platforms.all;
+  };
+}
