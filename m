From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: 0.43.0 -> 0.44.1
Date: Fri, 29 May 2026 08:20:15 +0000
Message-ID: <525473.c4572519690@nixpkgs.nixlore.dev>
In-Reply-To: <525473@nixpkgs.nixlore.dev>
References: <525473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525473#issuecomment-4572519690
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Google's antygravity generated the following diff in my case, you may find it useful (vscode plugin builds fine with it on my side)
```
@@ -54,9 +54,14 @@ buildNpmPackage (finalAttrs: {
     # Remove node-pty dependency from packages/core/package.json
     ${jq}/bin/jq 'del(.optionalDependencies."node-pty")' packages/core/package.json > packages/core/package.json.tmp && mv packages/core/package.json.tmp packages/core/package.json
 
-    # Fix ripgrep path for SearchText; ensureRgPath() on its own may return the path to a dynamically-linked ripgrep binary without required libraries
+    # Trust the Nix store path by adding it to standard system prefixes
+    substituteInPlace packages/core/src/utils/paths.ts \
+      --replace-fail "'/sbin'," "'/sbin', '/nix/store',"
+
+    # Fix ripgrep path for SearchText
     substituteInPlace packages/core/src/tools/ripGrep.ts \
-      --replace-fail "await ensureRgPath();" "'${lib.getExe ripgrep}';"
+      --replace-fail 'export async function resolveRipgrepPath(): Promise<string | null> {' \
+        'export async function resolveRipgrepPath(): Promise<string | null> { if (true as boolean) return "${lib.getExe ripgrep}";'
```
Also run `nix fmt pkgs/by-name/ge/gemini-cli/package.nix` to make CI happy.
And last checkbox in the PR message is now necessary AFAIK (about automation/AI policy).
