From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] codex-acp: 2.1.1 -> 2.8.0
Date: Fri, 20 Nov 2026 03:55:45 +0000
Message-ID: <590727.patch.01d4c1b48766@nixpkgs.nixlore.dev>
In-Reply-To: <590727@nixpkgs.nixlore.dev>
References: <590727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590727/commits/01d4c1b48766d0fa2120ad239f5a21d5b58fd63c
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: OpenAI GPT-6.1 Sol high in omp/18.22.0

Changelog: https://github.com/agentclientprotocol/codex-acp/releases/tag/v2.8.0
---
 pkgs/by-name/co/codex-acp/package.nix         | 15 +++++++-------
 .../co/codex-acp/test-codex-path.patch        | 20 -------------------
 2 files changed, 8 insertions(+), 27 deletions(-)
 delete mode 100644 pkgs/by-name/co/codex-acp/test-codex-path.patch

diff --git a/pkgs/by-name/co/codex-acp/package.nix b/pkgs/by-name/co/codex-acp/package.nix
index d49d6850a357..8a30b85b8dd7 100644
--- a/pkgs/by-name/co/codex-acp/package.nix
+++ b/pkgs/by-name/co/codex-acp/package.nix
@@ -11,21 +11,22 @@
 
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
+  npmDepsHash = "sha256-osqAy2cjtBbWNEZcMeVZxi2pVbCTReZY8Nd+KPJJRAo=";
 
-  patches = [
-    # https://github.com/agentclientprotocol/codex-acp/pull/609
-    ./test-codex-path.patch
-  ];
+  postPatch = ''
+    # Leave enough stack for native serialization after the JavaScript walk.
+    substituteInPlace src/JsonSnapshot.ts \
+      --replace-fail 'const MAX_DEPTH = 256;' 'const MAX_DEPTH = 32;'
+  '';
 
   nativeBuildInputs = [ makeBinaryWrapper ];
 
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
