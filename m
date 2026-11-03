From: "Tom Pansino" <2768420+tpansino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] codex-acp: 2.1.1 -> 2.8.0
Date: Tue, 03 Nov 2026 18:50:50 +0000
Message-ID: <582790.patch.8ec0f900e04e@nixpkgs.nixlore.dev>
In-Reply-To: <582790@nixpkgs.nixlore.dev>
References: <582790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582790/commits/8ec0f900e04ecaea9d1bd6624eadb118ade41648
X-GitHub-Login: tpansino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the GitHub releases API so preview releases do not hide stable
versions from the updater.

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/co/codex-acp/package.nix         | 18 ++++++++---------
 .../co/codex-acp/test-codex-path.patch        | 20 -------------------
 2 files changed, 8 insertions(+), 30 deletions(-)
 delete mode 100644 pkgs/by-name/co/codex-acp/test-codex-path.patch

diff --git a/pkgs/by-name/co/codex-acp/package.nix b/pkgs/by-name/co/codex-acp/package.nix
index d49d6850a357..63f9f4aca470 100644
--- a/pkgs/by-name/co/codex-acp/package.nix
+++ b/pkgs/by-name/co/codex-acp/package.nix
@@ -11,21 +11,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "codex-acp";
-  version = "2.1.1";
+  version = "2.8.0";
 
   src = fetchFromGitHub {
     owner = "agentclientprotocol";
     repo = "codex-acp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bSxt9vtFnIrdZDmFJdYAfqkgm4BrGYKe420RamPkZvg=";
+    hash = "sha256-e5EcyiQrayZ+FRUrVq0GC0XrSNn4BAM9lGVeroZyjIQ=";
   };
 
-  npmDepsHash = "sha256-7v7QE0cmYsd3JGu0VoT53yZ1rb9wYB+tXt05G1EEvz8=";
-
-  patches = [
-    # https://github.com/agentclientprotocol/codex-acp/pull/609
-    ./test-codex-path.patch
-  ];
+  npmDepsHash = "sha256-osqAy2cjtBbWNEZcMeVZxi2pVbCTReZY8Nd+KPJJRAo=";
 
   nativeBuildInputs = [ makeBinaryWrapper ];
 
@@ -39,7 +34,8 @@ buildNpmPackage (finalAttrs: {
       --set-default CODEX_PATH ${lib.getExe codex}
   '';
 
-  # Codex's managed preferences sync fails in the Darwin sandbox.
+  # Codex's managed preferences sync fails for Darwin build users with /var/empty homes.
+  # https://github.com/openai/codex/issues/50072
   doCheck = !stdenv.hostPlatform.isDarwin;
 
   checkPhase = ''
@@ -55,7 +51,9 @@ buildNpmPackage (finalAttrs: {
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--use-github-releases" ];
+  };
 
   meta = {
     description = "ACP adapter for Codex CLI";
diff --git a/pkgs/by-name/co/codex-acp/test-codex-path.patch b/pkgs/by-name/co/codex-acp/test-codex-path.patch
deleted file mode 100644
index 3bfc3c65ee88..000000000000
--- a/pkgs/by-name/co/codex-acp/test-codex-path.patch
+++ /dev/null
@@ -1,20 +0,0 @@
-diff --git a/src/__tests__/acp-test-utils.ts b/src/__tests__/acp-test-utils.ts
-index df6bcb74..b905d792 100644
---- a/src/__tests__/acp-test-utils.ts
-+++ b/src/__tests__/acp-test-utils.ts
-@@ -190,7 +190,14 @@ export function createBaseTestFixture(config: ConnectionConfig): TestFixture {
-  * Use for integration tests that need to interact with the actual Codex binary.
-  */
- export function createTestFixture(): TestFixture {
--    const pathToCodex = path.resolve(process.cwd(), "node_modules", ".bin", process.platform === 'win32' ? "codex.cmd" : "codex");
-+    const bundledCodexPath = path.resolve(
-+        process.cwd(),
-+        "node_modules",
-+        ".bin",
-+        process.platform === 'win32' ? "codex.cmd" : "codex",
-+    );
-+    const pathToCodex = process.env["CODEX_PATH"] ?? bundledCodexPath;
-+
-     if (!fs.existsSync(pathToCodex)) {
-         throw new Error(`Codex binary not found at ${pathToCodex}. Did you run 'npm install'?`);
-     }
