From: "Theo Paris" <theo@theoparis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] radare2: add withPlugins support
Date: Sun, 05 Jul 2026 01:56:03 +0000
Message-ID: <538556.patch.429a9fc1d050@nixpkgs.nixlore.dev>
In-Reply-To: <538556@nixpkgs.nixlore.dev>
References: <538556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538556/commits/429a9fc1d0508e924cf17e201c039634c0070d55
X-GitHub-Login: theoparis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds radare2.withPlugins (p: [ p.r2ghidra ]), following the same
pattern as rizin.withPlugins. The wrapper merges the requested plugin
outputs' lib/radare2/plugins directories via symlinkJoin, then wraps
the radare2 binaries to set XDG_DATA_HOME so radare2's existing "home"
plugin-scanning picks them up (dir.plugins itself is baked in at
radare2's own build time, so it can't point at the merged plugin set).

Assisted-by: Claude Sonnet 5 <noreply@anthropic.com>
Signed-off-by: Theo Paris <theo@theoparis.com>
---
 .../tools/analysis/radare2/wrapper.nix        | 40 +++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/development/tools/analysis/radare2/wrapper.nix

diff --git a/pkgs/development/tools/analysis/radare2/wrapper.nix b/pkgs/development/tools/analysis/radare2/wrapper.nix
new file mode 100644
index 000000000000..a7963fa0b760
--- /dev/null
+++ b/pkgs/development/tools/analysis/radare2/wrapper.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  makeWrapper,
+  symlinkJoin,
+  radare2,
+  plugins,
+}:
+symlinkJoin {
+  name = "radare2-with-plugins-${radare2.version}";
+
+  paths = [ radare2 ] ++ plugins;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  passthru = {
+    unwrapped = radare2;
+  };
+
+  postBuild = ''
+    mkdir -p $out/share/radare2-plugins-home/radare2
+    ln -s $out/lib/radare2/plugins $out/share/radare2-plugins-home/radare2/plugins
+
+    wrapperArgs=(--set XDG_DATA_HOME "$out/share/radare2-plugins-home")
+    # r2ghidra looks up its sleigh specs relative to $SLEIGHHOME instead of
+    # scanning dir.plugins/XDG_DATA_HOME like other plugins.
+    if [ -d "$out/lib/radare2/plugins/r2ghidra_sleigh" ]; then
+      wrapperArgs+=(--set SLEIGHHOME "$out/lib/radare2/plugins/r2ghidra_sleigh")
+    fi
+
+    rm $out/bin/*
+    for binary in $(ls ${radare2}/bin); do
+      makeWrapper ${radare2}/bin/$binary $out/bin/$binary "''${wrapperArgs[@]}"
+    done
+  '';
+
+  meta = radare2.meta // {
+    # prefer wrapped over unwrapped
+    priority = (radare2.meta.priority or lib.meta.defaultPriority) - 1;
+  };
+}
