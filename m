From: "tjswysqh-afk" <225861314+tjswysqh-afk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] rosec: embed packaged wasm provider digests
Date: Sun, 22 Nov 2026 09:09:03 +0000
Message-ID: <591653.patch.e297d85bd7cf@nixpkgs.nixlore.dev>
In-Reply-To: <591653@nixpkgs.nixlore.dev>
References: <591653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591653/commits/e297d85bd7cfac08815a3cffda155621f3931f83
X-GitHub-Login: tjswysqh-afk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Grok grok-4.7
---
 pkgs/by-name/ro/rosec/package.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/pkgs/by-name/ro/rosec/package.nix b/pkgs/by-name/ro/rosec/package.nix
index a2f75b9b3983..c05061b57d8d 100644
--- a/pkgs/by-name/ro/rosec/package.nix
+++ b/pkgs/by-name/ro/rosec/package.nix
@@ -13,6 +13,7 @@
   zstd,
   nixosTests,
   nix-update-script,
+  runCommand,
   provider ? [ ],
 }:
 symlinkJoin (
@@ -20,6 +21,29 @@ symlinkJoin (
   let
     inherit (finalAttrs) version;
 
+    # Upstream embeds this file at host compile time (rosec-wasm/build.rs).
+    # Paths are the provider outputs themselves: discovery scans those
+    # directories, and trust is the exact path plus both file hashes.
+    # symlinkJoin would present a different path, which would fail closed.
+    packagedProvidersManifest = runCommand "rosec-packaged-providers.json" { } ''
+      set -eu
+      {
+        echo '['
+        ${lib.concatMapStringsSep "\n        echo ','\n" (p: ''
+          wasm="${p}/lib/rosec/providers/${p.rosecWasmFile}"
+          policy="$wasm.policy.toml"
+          test -f "$wasm"
+          test -f "$policy"
+          wasm_sha256=$(sha256sum "$wasm" | cut -d' ' -f1)
+          policy_sha256=$(sha256sum "$policy" | cut -d' ' -f1)
+          printf '  {"path":"%s","wasm_sha256":"%s","policy_sha256":"%s"}' \
+            "$wasm" "$wasm_sha256" "$policy_sha256"
+        '') provider}
+        echo
+        echo ']'
+      } > "$out"
+    '';
+
     src = fetchFromGitHub {
       owner = "jmylchreest";
       repo = "rosec";
@@ -67,6 +91,9 @@ symlinkJoin (
         stdenv.cc.cc.lib
         zstd
       ];
+      env = lib.optionalAttrs (provider != [ ]) {
+        ROSEC_PACKAGED_PROVIDERS = packagedProvidersManifest;
+      };
 
       preCheck = ''
         # 0.0.40 tests spawn dbus-daemon, which opens the compiled-in
