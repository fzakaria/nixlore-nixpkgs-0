From: "Myzel394" <myzel394.xyllian@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] navidromePlugins.navidrome-musixmatch-plugin: init at 0.4.2
Date: Sun, 27 Sep 2026 11:01:28 +0000
Message-ID: <567432.patch.2e913132f0fb@nixpkgs.nixlore.dev>
In-Reply-To: <567432@nixpkgs.nixlore.dev>
References: <567432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567432/commits/2e913132f0fbd4cf87a25fcd594775fc32d40175
X-GitHub-Login: Myzel394
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../navidrome-musixmatch-plugin/package.nix   | 93 +++++++++++++++++++
 1 file changed, 93 insertions(+)
 create mode 100644 pkgs/by-name/na/navidrome/plugins/navidrome-musixmatch-plugin/package.nix

diff --git a/pkgs/by-name/na/navidrome/plugins/navidrome-musixmatch-plugin/package.nix b/pkgs/by-name/na/navidrome/plugins/navidrome-musixmatch-plugin/package.nix
new file mode 100644
index 000000000000..a2a09fb1b364
--- /dev/null
+++ b/pkgs/by-name/na/navidrome/plugins/navidrome-musixmatch-plugin/package.nix
@@ -0,0 +1,93 @@
+{
+  buildNavidromePlugin,
+  pkgs,
+  lib,
+  ...
+}:
+
+buildNavidromePlugin rec {
+  pname = "navidrome-musixmatch-plugin";
+  version = "0.4.2";
+
+  src = pkgs.fetchFromGitHub {
+    owner = "Myzel394";
+    repo = "navidrome-musixmatch-plugin";
+    tag = "v${version}";
+    hash = "sha256-XAIiXSgbY1p1YoeD8gaf8VSQeaoyTrxkB8ez7BZyPvg=";
+  };
+
+  modRoot = "plugin";
+
+  vendorHash = "sha256-DcsE8fLyAk7N7/95SdJglSAduc0THbVtPthtMogDVv4=";
+
+  # The following `buildPhase` produces a better and more optimized output than the default one,
+  # it's also what Navidrome suggests (https://github.com/navidrome/navidrome/blob/master/plugins/README.md#go-with-tinygo-recommended)
+  # and this is what the the plugin owner uses to build the plugin.
+  nativeBuildInputs = with pkgs; [
+    tinygo
+    binaryen
+    jq
+    zip
+    advancecomp
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    export HOME=$(mktemp -d)
+
+    tinygo build \
+      -target=wasip1 \
+      -buildmode=c-shared \
+      -opt=z \
+      -no-debug \
+      -panic=trap \
+      -gc=leaking \
+      -o plugin.wasm .
+
+    # Optimize the output
+    wasm-opt -Oz \
+      --strip-debug \
+      --strip-producers \
+      --strip-target-features \
+      --vacuum \
+      --dce \
+      --remove-unused-module-elements \
+      --converge \
+      plugin.wasm -o plugin.wasm
+
+    # JSON can be safely minified to save some bytes
+    jq -c . manifest.json > manifest.json.tmp
+    mv manifest.json.tmp manifest.json
+
+    runHook postBuild
+  '';
+
+  # The helper's Go build and checks expect its default build output.
+  postBuild = "";
+  checkPhase = "";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share
+    # Use only the TinyGo-produced artifacts in the plugin archive.
+    touch -t 202001010000.00 manifest.json plugin.wasm
+    TZ=UTC zip -X -D $out/share/${pname}.ndp manifest.json plugin.wasm
+    # shrink to absolute smallest possible zip file
+    advzip -z -4 $out/share/${pname}.ndp
+
+    runHook postInstall
+  '';
+
+  # The helper's postInstall expects $GOPATH/bin/plugin.wasm.
+  postInstall = "";
+
+  meta = {
+    description = "Scrape lyrics (plain & synced) from Musixmatch, the official lyrics provider for Spotify | No Auth required";
+    homepage = "https://github.com/Myzel394/navidrome-musixmatch-plugin";
+    changelog = "https://github.com/Myzel394/navidrome-musixmatch-plugin/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+  };
+}
