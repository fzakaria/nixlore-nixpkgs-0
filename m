From: "Angel J" <78835633+Iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] oxlint: use nodejs-slim_24 and simplify install checks
Date: Mon, 10 Aug 2026 20:24:36 +0000
Message-ID: <551257.patch.c83b8ca7a689@nixpkgs.nixlore.dev>
In-Reply-To: <551257@nixpkgs.nixlore.dev>
References: <551257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551257/commits/c83b8ca7a689e3b55e7950ac7105c29a702e1670
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Cursor (Cursor Grok 4.5)
---
 pkgs/by-name/ox/oxlint/package.nix | 96 +++++++++---------------------
 1 file changed, 28 insertions(+), 68 deletions(-)

diff --git a/pkgs/by-name/ox/oxlint/package.nix b/pkgs/by-name/ox/oxlint/package.nix
index ddf2e0f6cd52..aca30f937d63 100644
--- a/pkgs/by-name/ox/oxlint/package.nix
+++ b/pkgs/by-name/ox/oxlint/package.nix
@@ -7,7 +7,7 @@
   pnpmConfigHook,
   pnpmBuildHook,
   nodejs_24,
-  nodejs-slim,
+  nodejs-slim_24,
   rustPlatform,
   cargo,
   rustc,
@@ -94,7 +94,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     chmod +x "$packageRoot/bin/oxlint"
 
-    makeBinaryWrapper "${lib.getExe nodejs-slim}" "$out/bin/oxlint" \
+    makeBinaryWrapper "${lib.getExe nodejs-slim_24}" "$out/bin/oxlint" \
       --add-flags "$packageRoot/bin/oxlint" \
       --prefix PATH : "${lib.makeBinPath [ tsgolint ]}"
 
@@ -107,79 +107,39 @@ stdenv.mkDerivation (finalAttrs: {
   installCheckPhase = ''
     runHook preInstallCheck
 
-    pluginTestDir="$(mktemp -d)"
-    cat > "$pluginTestDir/plugin.mjs" <<'EOF'
-    const plugin = {
+    expectFail() {
+      local needle="$1"; shift
+      local output
+      output="$("$@" 2>&1)" && {
+        printf 'expected `%s` to fail\n%s\n' "$*" "$output" >&2
+        exit 1
+      }
+      grep -Fq "$needle" <<<"$output"
+    }
+
+    cd "$(mktemp -d)"
+
+    cat >plugin.mjs <<'EOF'
+    export default {
       meta: { name: "smoke-plugin" },
       rules: {
         "always-error": {
-          create(context) {
-            return {
-              Program(node) {
-                context.report({ node, message: "plugin-smoke-ok" });
-              },
-            };
-          },
+          create: (context) => ({
+            Program(node) {
+              context.report({ node, message: "plugin-smoke-ok" });
+            },
+          }),
         },
       },
     };
-    export default plugin;
-    EOF
-    cat > "$pluginTestDir/.oxlintrc.jsonc" <<'EOF'
-    {
-      "jsPlugins": ["./plugin.mjs"],
-      "rules": {
-        "smoke-plugin/always-error": "error"
-      }
-    }
-    EOF
-    printf 'const value = 1;\n' > "$pluginTestDir/input.js"
-
-    (
-      cd "$pluginTestDir"
-      set +e
-      pluginOutput="$($out/bin/oxlint input.js 2>&1)"
-      pluginStatus=$?
-      set -e
-      test "$pluginStatus" -ne 0
-      printf '%s\n' "$pluginOutput" | grep -F "plugin-smoke-ok" > /dev/null
-    )
-
-    typeAwareTestDir="$(mktemp -d)"
-    cat > "$typeAwareTestDir/.oxlintrc.jsonc" <<'EOF'
-    {
-      "rules": {
-        "typescript/no-unnecessary-type-assertion": "error"
-      }
-    }
-    EOF
-    cat > "$typeAwareTestDir/tsconfig.json" <<'EOF'
-    {
-      "compilerOptions": {
-        "target": "es2024",
-        "lib": ["ES2024", "DOM"],
-        "module": "es2022",
-        "strict": true,
-        "skipLibCheck": true
-      }
-    }
-    EOF
-    cat > "$typeAwareTestDir/input.ts" <<'EOF'
-    const str: string = "hello";
-    const redundant = str as string;
-
-    export {};
     EOF
+    echo '{"jsPlugins":["./plugin.mjs"],"rules":{"smoke-plugin/always-error":"error"}}' >plugin.jsonc
+    echo 'void 0;' >plugin.js
+    expectFail plugin-smoke-ok "$out/bin/oxlint" -c plugin.jsonc plugin.js
 
-    (
-      cd "$typeAwareTestDir"
-      set +e
-      typeAwareOutput="$($out/bin/oxlint --type-aware input.ts 2>&1)"
-      typeAwareStatus=$?
-      set -e
-      test "$typeAwareStatus" -ne 0
-      printf '%s\n' "$typeAwareOutput" | grep -F "no-unnecessary-type-assertion" > /dev/null
-    )
+    echo 'const s: string = ""; const _: string = s as string;' >type-aware.ts
+    expectFail no-unnecessary-type-assertion \
+      "$out/bin/oxlint" -D typescript/no-unnecessary-type-assertion --type-aware type-aware.ts
 
     runHook postInstallCheck
   '';
@@ -195,6 +155,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ iamanaws ];
     mainProgram = "oxlint";
-    inherit (nodejs-slim.meta) platforms;
+    inherit (nodejs-slim_24.meta) platforms;
   };
 })
