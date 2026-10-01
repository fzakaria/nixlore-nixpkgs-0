From: "Connor Nelson" <Connor@ConnorNelson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cf: init at 1.0.0-beta.18
Date: Thu, 01 Oct 2026 21:36:36 +0000
Message-ID: <569193.patch.dd23b92c6c38@nixpkgs.nixlore.dev>
In-Reply-To: <569193@nixpkgs.nixlore.dev>
References: <569193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569193/commits/dd23b92c6c388148317754600554f86eb83417c4
X-GitHub-Login: ConnorNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package the official Cloudflare CLI with its locked pnpm workspace,
native runtime fixups, shell completions, and functional tests.

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/cf/cf/package.nix | 155 +++++++++++++++++++++++++++++++++
 pkgs/by-name/cf/cf/test.mjs    | 101 +++++++++++++++++++++
 pkgs/by-name/cf/cf/tests.nix   |  19 ++++
 3 files changed, 275 insertions(+)
 create mode 100644 pkgs/by-name/cf/cf/package.nix
 create mode 100644 pkgs/by-name/cf/cf/test.mjs
 create mode 100644 pkgs/by-name/cf/cf/tests.nix

diff --git a/pkgs/by-name/cf/cf/package.nix b/pkgs/by-name/cf/cf/package.nix
new file mode 100644
index 000000000000..9ea110a6fe7a
--- /dev/null
+++ b/pkgs/by-name/cf/cf/package.nix
@@ -0,0 +1,155 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  callPackage,
+  fetchPnpmDeps,
+  pnpmConfigHook,
+  pnpm_12,
+  nodejs,
+  makeBinaryWrapper,
+  installShellFiles,
+  autoPatchelfHook,
+  patchelfUnstable,
+  cacert,
+  nix-update-script,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cf";
+  version = "1.0.0-beta.18";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "cloudflare";
+    repo = "cf";
+    tag = "cf@${finalAttrs.version}";
+    hash = "sha256-3AjBiAO5mlEMMyzTrq5n3gnhyI7WL8vSTIHIo0bt9ig=";
+  };
+
+  pnpmWorkspaces = [ "cf" ];
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      pnpmWorkspaces
+      ;
+    pnpm = pnpm_12;
+    fetcherVersion = 4;
+    # Avoid pnpm's macOS clone probe leaving v11/links in the dependency archive.
+    pnpmInstallFlags = [ "--package-import-method=copy" ];
+    hash = "sha256-N7S2/X/5k1ae8c35K6If61V0cyFwj4TDmUkp+Ctdpes=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    pnpm_12
+    pnpmConfigHook
+    makeBinaryWrapper
+    installShellFiles
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    autoPatchelfHook
+    # Older patchelf corrupts libvips's .init section when extending its RPATH.
+    # https://github.com/NixOS/patchelf/issues/639
+    patchelfUnstable
+  ];
+
+  # The npm distribution includes native workerd and sharp binaries.
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ stdenv.cc.cc.lib ];
+
+  env.NODE_OPTIONS = "--max-old-space-size=4096";
+
+  buildPhase = ''
+    runHook preBuild
+    # Generated commands are committed; the build task regenerates them online.
+    pnpm --filter cf exec vp pack
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    pnpm config set --location=project injectWorkspacePackages true
+    pnpm --filter cf --prod deploy $out/lib/cf
+    # Replace workerd's postinstall copy with a link to its platform package.
+    for workerd in $out/lib/cf/node_modules/.pnpm/workerd@*/node_modules/workerd; do
+      ln -sfr "$workerd"/../@cloudflare/workerd-*/bin/workerd "$workerd/bin/workerd"
+    done
+    makeWrapper ${lib.getExe nodejs} $out/bin/cf \
+      --inherit-argv0 \
+      --add-flags $out/lib/cf/bin/cf \
+      --prefix PATH : ${lib.makeBinPath [ nodejs ]} \
+      --set-default SSL_CERT_FILE ${cacert}/etc/ssl/certs/ca-bundle.crt
+    ln -s cf $out/bin/cloudflare
+    runHook postInstall
+  '';
+
+  preFixup = ''
+    stripExclude+=("*.js" "*.mjs" "*.ts" "*.map" "*.json" "*.md")
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
+  versionCheckKeepEnvironment = [ "HOME" ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    for shell in bash zsh fish; do
+      CF_SEND_TELEMETRY=false DO_NOT_TRACK=1 $out/bin/cf complete "$shell" > "cf.$shell"
+      # Bash's readonly globals would collide when both names are loaded.
+      if [[ $shell == bash ]]; then
+        sed -i 's/ShellCompDirective/__cf_ShellCompDirective/g' "cf.$shell"
+      fi
+      installShellCompletion --cmd cf --$shell "cf.$shell"
+      # Upstream generates scripts for cf even when invoked as cloudflare.
+      sed 's/cf/cloudflare/g' "cf.$shell" > "cloudflare.$shell"
+      installShellCompletion --cmd cloudflare --$shell "cloudflare.$shell"
+    done
+  '';
+
+  passthru.updateScript = nix-update-script {
+    # Upstream currently publishes beta releases.
+    extraArgs = [
+      "--version=unstable"
+      "--version-regex=cf@(.*)"
+    ];
+  };
+
+  passthru.tests.functional = callPackage ./tests.nix {
+    inherit nodejs;
+    cf = finalAttrs.finalPackage;
+  };
+
+  meta = {
+    description = "Command-line interface for the Cloudflare API and Workers";
+    homepage = "https://developers.cloudflare.com/cf";
+    changelog = "https://github.com/cloudflare/cf/blob/cf@${finalAttrs.version}/packages/cli/CHANGELOG.md";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ connornelson ];
+    mainProgram = "cf";
+    # The CLI is built from source; npm supplies native binaries and WASM.
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryNativeCode
+      binaryBytecode
+    ];
+    # Platforms supported by both Nixpkgs and workerd's npm distribution.
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "aarch64-darwin"
+    ];
+  };
+})
diff --git a/pkgs/by-name/cf/cf/test.mjs b/pkgs/by-name/cf/cf/test.mjs
new file mode 100644
index 000000000000..6471bca70a23
--- /dev/null
+++ b/pkgs/by-name/cf/cf/test.mjs
@@ -0,0 +1,101 @@
+import assert from "node:assert/strict";
+import { execFile } from "node:child_process";
+import { once } from "node:events";
+import { createServer } from "node:http";
+import { createRequire } from "node:module";
+import { dirname, join, resolve } from "node:path";
+import { promisify } from "node:util";
+
+const [binary, version, packagePath] = process.argv.slice(2);
+const execFileAsync = promisify(execFile);
+const environment = {
+  ...process.env,
+  CF_SEND_TELEMETRY: "false",
+  DO_NOT_TRACK: "1",
+  XDG_CONFIG_HOME: resolve("config"),
+  CLOUDFLARE_REGISTRY_PATH: resolve("registry"),
+};
+
+function run(args, executable = binary, extraEnvironment = {}) {
+  return execFileAsync(executable, args, {
+    env: { ...environment, ...extraEnvironment },
+    encoding: "utf8",
+    timeout: 45000,
+    killSignal: "SIGKILL",
+  });
+}
+
+const requireCli = createRequire(join(packagePath, "lib/cf/package.json"));
+const requireMiniflare = createRequire(requireCli.resolve("miniflare"));
+
+// Regression test for libvips corruption during ELF patching.
+const sharp = requireMiniflare("sharp");
+const image = await sharp({
+  create: { width: 1, height: 1, channels: 3, background: "red" },
+}).png().toBuffer();
+assert.deepEqual([...await sharp(image).raw().toBuffer()], [255, 0, 0]);
+console.log("Sharp image conversion works");
+
+for (const executable of [binary, join(dirname(binary), "cloudflare")]) {
+  const result = await run(["--version"], executable);
+  assert.ok((result.stdout + result.stderr).includes(version));
+}
+console.log("Both executable names report the expected version");
+
+const matches = JSON.parse((await run(["cli", "search", "create a DNS record"])).stdout);
+assert.equal(matches[0].command, "cf dns records create");
+const schema = JSON.parse((await run(["schema", "zones", "create"])).stdout);
+assert.equal(schema.httpMethod, "POST");
+assert.equal(schema.path, "/zones");
+const completions = (await run(["complete", "--", "zones", "c"])).stdout.split("\n");
+assert.ok(completions.some((line) => line.split("\t")[0] === "create"));
+console.log("Command search, schema metadata, and completion candidates work");
+
+const local = ["--local", "--persist-to", resolve("state")];
+const namespace = ["--namespace-id", "nixpkgs-test"];
+await run(["kv", "keys", "put", "greeting", "--body", "hello", ...namespace, ...local]);
+assert.equal((await run(["kv", "keys", "get", "greeting", "--text", ...namespace, ...local])).stdout, "hello");
+console.log("Local KV persists across CLI processes, which exit cleanly");
+
+const database = "38a2e1b9-3a45-4f6e-9d0c-8b7a6c5d4e3f";
+await run(["d1", "raw", database, "--sql",
+  "CREATE TABLE test (value TEXT); INSERT INTO test VALUES ('hello');", ...local]);
+const query = JSON.parse((await run([
+  "d1", "raw", database, "--sql", "SELECT value FROM test;", ...local,
+])).stdout);
+assert.equal(query[0].success, true);
+assert.deepEqual(query[0].results, { columns: ["value"], rows: [["hello"]] });
+console.log("Local D1 persists across CLI processes, which exit cleanly");
+
+const requests = [];
+const zones = [{ id: "nixpkgs-zone", name: "example.test" }];
+const server = createServer((request, response) => {
+  requests.push({ method: request.method, url: request.url, headers: request.headers });
+  response.writeHead(200, { "Content-Type": "application/json" });
+  response.end(JSON.stringify({
+    success: true,
+    errors: [],
+    messages: [],
+    result: zones,
+    result_info: { page: 1, per_page: 20, count: 1, total_count: 1 },
+  }));
+});
+server.listen(0, "127.0.0.1");
+await once(server, "listening");
+try {
+  const baseUrl = `http://127.0.0.1:${server.address().port}/client/v4`;
+  const result = await run(["zones", "list", "--name", "example.test"], binary, {
+    CLOUDFLARE_API_TOKEN: "nixpkgs-test-token",
+    CLOUDFLARE_API_BASE_URL: baseUrl,
+  });
+  assert.deepEqual(JSON.parse(result.stdout), zones);
+  assert.equal(requests.length, 1);
+  assert.equal(requests[0].method, "GET");
+  const url = new URL(requests[0].url, baseUrl);
+  assert.equal(url.pathname, "/client/v4/zones");
+  assert.equal(url.searchParams.get("name"), "example.test");
+  assert.equal(requests[0].headers.authorization, "Bearer nixpkgs-test-token");
+} finally {
+  await promisify(server.close.bind(server))();
+}
+console.log("API commands send the expected authenticated request to a local test server");
diff --git a/pkgs/by-name/cf/cf/tests.nix b/pkgs/by-name/cf/cf/tests.nix
new file mode 100644
index 000000000000..638431a33d03
--- /dev/null
+++ b/pkgs/by-name/cf/cf/tests.nix
@@ -0,0 +1,19 @@
+{
+  cf,
+  lib,
+  runCommand,
+  nodejs,
+  writableTmpDirAsHomeHook,
+}:
+
+runCommand "cf-functional-tests"
+  {
+    nativeBuildInputs = [
+      nodejs
+      writableTmpDirAsHomeHook
+    ];
+  }
+  ''
+    node ${./test.mjs} ${lib.getExe cf} ${cf.version} ${cf}
+    touch $out
+  ''
