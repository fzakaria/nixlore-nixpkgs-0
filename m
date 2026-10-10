From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] codex-acp: use packaged Codex in tests
Date: Sat, 10 Oct 2026 20:50:20 +0000
Message-ID: <572596.patch.2183c6062026@nixpkgs.nixlore.dev>
In-Reply-To: <572596@nixpkgs.nixlore.dev>
References: <572596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572596/commits/2183c60620266fb6dbb17704b9d0e9c79f1a6e7e
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codex-acp/package.nix         |  7 +++++++
 .../co/codex-acp/test-codex-path.patch        | 20 +++++++++++++++++++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/co/codex-acp/test-codex-path.patch

diff --git a/pkgs/by-name/co/codex-acp/package.nix b/pkgs/by-name/co/codex-acp/package.nix
index c323c636bab4..3c4a68e100c8 100644
--- a/pkgs/by-name/co/codex-acp/package.nix
+++ b/pkgs/by-name/co/codex-acp/package.nix
@@ -21,8 +21,15 @@ buildNpmPackage (finalAttrs: {
 
   npmDepsHash = "sha256-7v7QE0cmYsd3JGu0VoT53yZ1rb9wYB+tXt05G1EEvz8=";
 
+  patches = [
+    # https://github.com/agentclientprotocol/codex-acp/pull/609
+    ./test-codex-path.patch
+  ];
+
   nativeBuildInputs = [ makeBinaryWrapper ];
 
+  env.CODEX_PATH = lib.getExe codex;
+
   postInstall = ''
     # Use the source-built Nixpkgs package instead of npm's bundled Codex binaries.
     rm -r $out/lib/node_modules/@agentclientprotocol/codex-acp/node_modules/@openai/codex*
diff --git a/pkgs/by-name/co/codex-acp/test-codex-path.patch b/pkgs/by-name/co/codex-acp/test-codex-path.patch
new file mode 100644
index 000000000000..3bfc3c65ee88
--- /dev/null
+++ b/pkgs/by-name/co/codex-acp/test-codex-path.patch
@@ -0,0 +1,20 @@
+diff --git a/src/__tests__/acp-test-utils.ts b/src/__tests__/acp-test-utils.ts
+index df6bcb74..b905d792 100644
+--- a/src/__tests__/acp-test-utils.ts
++++ b/src/__tests__/acp-test-utils.ts
+@@ -190,7 +190,14 @@ export function createBaseTestFixture(config: ConnectionConfig): TestFixture {
+  * Use for integration tests that need to interact with the actual Codex binary.
+  */
+ export function createTestFixture(): TestFixture {
+-    const pathToCodex = path.resolve(process.cwd(), "node_modules", ".bin", process.platform === 'win32' ? "codex.cmd" : "codex");
++    const bundledCodexPath = path.resolve(
++        process.cwd(),
++        "node_modules",
++        ".bin",
++        process.platform === 'win32' ? "codex.cmd" : "codex",
++    );
++    const pathToCodex = process.env["CODEX_PATH"] ?? bundledCodexPath;
++
+     if (!fs.existsSync(pathToCodex)) {
+         throw new Error(`Codex binary not found at ${pathToCodex}. Did you run 'npm install'?`);
+     }
