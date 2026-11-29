From: "krokosik" <krokosik@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] split-pro: init at 2.2.0
Date: Sun, 29 Nov 2026 12:00:32 +0000
Message-ID: <595003.patch.2aa7c225e894@nixpkgs.nixlore.dev>
In-Reply-To: <595003@nixpkgs.nixlore.dev>
References: <595003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595003/commits/2aa7c225e894c36473251aca4b0f5d54b99c48b3
X-GitHub-Login: krokosik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/sp/split-pro/normalize-next.cjs |  75 +++++++++++
 pkgs/by-name/sp/split-pro/package.nix        | 125 +++++++++++++++++++
 2 files changed, 200 insertions(+)
 create mode 100644 pkgs/by-name/sp/split-pro/normalize-next.cjs
 create mode 100644 pkgs/by-name/sp/split-pro/package.nix

diff --git a/pkgs/by-name/sp/split-pro/normalize-next.cjs b/pkgs/by-name/sp/split-pro/normalize-next.cjs
new file mode 100644
index 000000000000..f1846f3f518f
--- /dev/null
+++ b/pkgs/by-name/sp/split-pro/normalize-next.cjs
@@ -0,0 +1,75 @@
+/*
+ * Removes the random values that `next build` embeds in its output, so that the package is
+ * reproducible and contains no secrets shared by every installation.
+ * Run at build time: node normalize-next.cjs <dist-dir>
+ *
+ * For preview mode and on-demand revalidation, Next.js compares the `__prerender_bypass` cookie
+ * or the `x-prerender-revalidate` header with `previewModeId` using plain `===` (see Next.js
+ * api-utils). A blank id would therefore match an empty header. Node exposes header values as
+ * latin1 strings, so they never contain characters above U+00FF. Next.js decodes cookie values
+ * with decodeURIComponent, which can produce any character except a lone UTF-16 surrogate: it
+ * throws on an encoded surrogate half, and the cookie is then ignored. An id that contains a lone
+ * surrogate therefore can't be matched by any request, and both features become unreachable.
+ * SplitPro uses neither of them.
+ *
+ * Server Actions encrypt their bound arguments with `encryptionKey`. SplitPro has no Server
+ * Actions, and the build fails if any appear. They would need a key generated for each
+ * installation and passed in at runtime (NEXT_SERVER_ACTIONS_ENCRYPTION_KEY).
+ */
+const fs = require('fs');
+const path = require('path');
+
+const distDir = process.argv[2];
+const UNMATCHABLE_PREVIEW_ID = 'disabled\uD800';
+
+const edit = (relative, change) => {
+  const file = path.join(distDir, relative);
+  const data = JSON.parse(fs.readFileSync(file, 'utf8'));
+  change(data);
+  fs.writeFileSync(file, JSON.stringify(data, null, 2));
+  return data;
+};
+
+const disablePreview = (props) => {
+  props.previewModeId = UNMATCHABLE_PREVIEW_ID;
+  props.previewModeSigningKey = '';
+  props.previewModeEncryptionKey = '';
+};
+edit('prerender-manifest.json', (manifest) => disablePreview(manifest.preview));
+edit('server/preview-props.json', disablePreview);
+
+const actions = edit('server/server-reference-manifest.json', (manifest) => {
+  const used = [...Object.keys(manifest.node ?? {}), ...Object.keys(manifest.edge ?? {})];
+  if (used.length) {
+    console.error(
+      `normalize-next: found ${used.length} Server Action(s). They need a per-installation ` +
+        'NEXT_SERVER_ACTIONS_ENCRYPTION_KEY at runtime; extend nix/ before packaging them.',
+    );
+    process.exit(1);
+  }
+  manifest.encryptionKey = '';
+});
+/*
+ * Next.js records the build machine's CPU count (minus one) as `experimental.cpus` in the config
+ * that it embeds in the output. The build uses it for parallelism, but the server does not, so
+ * pin it to keep builds on different machines identical.
+ */
+edit('required-server-files.json', (files) => {
+  files.config.experimental.cpus = 1;
+});
+const serverJs = path.join(distDir, '..', 'server.js');
+const server = fs.readFileSync(serverJs, 'utf8');
+const pinned = server.replace(/"cpus":\d+/g, '"cpus":1');
+if (pinned === server && !server.includes('"cpus":1')) {
+  console.error(
+    'normalize-next: no "cpus" entry in server.js; check how Next.js embeds its config.',
+  );
+  process.exit(1);
+}
+fs.writeFileSync(serverJs, pinned);
+
+// The .js version of the manifest holds the same JSON as a string literal.
+fs.writeFileSync(
+  path.join(distDir, 'server/server-reference-manifest.js'),
+  `self.__RSC_SERVER_MANIFEST=${JSON.stringify(JSON.stringify(actions, null, 2))}`,
+);
diff --git a/pkgs/by-name/sp/split-pro/package.nix b/pkgs/by-name/sp/split-pro/package.nix
new file mode 100644
index 000000000000..bf375842135d
--- /dev/null
+++ b/pkgs/by-name/sp/split-pro/package.nix
@@ -0,0 +1,125 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nodejs_22,
+  pnpm_12,
+  fetchPnpmDeps,
+  pnpmConfigHook,
+  makeBinaryWrapper,
+  prisma-engines_7,
+  openssl,
+  nixosTests,
+  nix-update-script,
+}:
+let
+  nodejs = nodejs_22;
+  pnpm = pnpm_12;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "split-pro";
+  version = "2.2.0";
+
+  src = fetchFromGitHub {
+    owner = "oss-apps";
+    repo = "split-pro";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ELsoEDzjUiov8+tMMLc9xF42xrAGkdCYbstcY2ZSMZ4=";
+  };
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    inherit pnpm;
+    fetcherVersion = 5;
+    hash = "sha256-QgIDb06iQvDNz/Znk9yH3W5tPwfu7X5w18Q60m+u4SM=";
+  };
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+    nodejs
+    pnpm
+    pnpmConfigHook
+    openssl
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  env = {
+    # Validating the environment at build time would need runtime secrets. The service validates
+    # it at startup instead.
+    SKIP_ENV_VALIDATION = "1";
+    DOCKER_OUTPUT = "1";
+    NEXT_TELEMETRY_DISABLED = "1";
+    NEXT_PUBLIC_APP_VERSION = finalAttrs.version;
+    # Prisma must never try to download engines inside the sandbox.
+    PRISMA_SKIP_POSTINSTALL_GENERATE = "1";
+    # The Prisma CLI from the lockfile needs the schema engine for `prisma generate` and would
+    # otherwise download it. nixpkgs' prisma-engines_7 can be older than the lockfile's Prisma
+    # (7.8 and 7.10 when this was written). That is fine because only `generate` uses it. At
+    # runtime, SplitPro talks to PostgreSQL through @prisma/adapter-pg and runs migrations itself.
+    PRISMA_SCHEMA_ENGINE_BINARY = "${prisma-engines_7}/bin/schema-engine";
+    PRISMA_ENGINES_CHECKSUM_IGNORE_MISSING = "1";
+    CHECKPOINT_DISABLE = "1";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+    # Without this, Next.js embeds a random build ID. The hash in the source's store path stays
+    # the same for the same source and changes whenever the source changes.
+    export NEXT_BUILD_ID=$(basename "$src" | cut -d- -f1)
+    pnpm prisma generate
+    pnpm build
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    app=$out/share/split-pro
+    mkdir -p $out/bin $app
+    cp -r .next/standalone/. $app/
+    mkdir -p $app/.next $app/prisma
+    # Output tracing may already have copied some of these. `cp -T` merges into the existing
+    # directory instead of nesting a second copy inside it.
+    cp -rT .next/static $app/.next/static
+    cp -rT public $app/public
+    cp -rT prisma/migrations $app/prisma/migrations
+
+    # Output tracing copies pnpm's hoisting symlinks but not every package that they point to.
+    find $app/node_modules -xtype l -delete
+
+    # Next.js writes its image optimisation cache below distDir, which is read-only here.
+    rm -rf $app/.next/cache
+    ln -s /var/cache/split-pro $app/.next/cache
+
+    # `next build` embeds random keys for preview mode and Server Actions. See the script.
+    node ${./normalize-next.cjs} $app/.next
+
+    # DOCKER_OUTPUT=1 marks a standalone build. At runtime it also makes SplitPro apply its
+    # bundled schema migrations on startup (src/migrations/index.ts), as the Docker image does.
+    makeWrapper ${lib.getExe nodejs} $out/bin/split-pro \
+      --add-flags $app/server.js \
+      --set-default NODE_ENV production \
+      --set DOCKER_OUTPUT 1 \
+      --set-default NEXT_TELEMETRY_DISABLED 1
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    inherit nodejs;
+    tests.nixos = nixosTests.split-pro;
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    maintainers = [ lib.maintainers.krokosik ];
+    description = "Open source alternative to Splitwise";
+    homepage = "https://github.com/oss-apps/split-pro";
+    changelog = "https://github.com/oss-apps/split-pro/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "split-pro";
+    platforms = lib.platforms.linux;
+  };
+})
