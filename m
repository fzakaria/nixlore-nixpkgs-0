From: "Dietrich Daroch" <Dietrich@Daroch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deepseek-harness): update fetchFromGitHub and pnpmDeps hash
Date: Tue, 18 Aug 2026 22:00:06 +0000
Message-ID: <554081.patch.b1391ff52500@nixpkgs.nixlore.dev>
In-Reply-To: <554081@nixpkgs.nixlore.dev>
References: <554081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554081/commits/b1391ff52500df4548bfd5042bae49b9a8035328
X-GitHub-Login: Dietr1ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

date the fetchFromGitHub and pnpmDeps hash to reflect the latest
mmit. Ensure the build process captures the correct commit hash
ring fetch. Adjust the install phase to handle pnpm workspace
ckages correctly. Update the updateScript and tests to ensure
mpatibility with the latest version.    deepseek-harness: init at 0.1.6-alpha.1

I let OpenCode+DeepSeek-Flash-v4 take a stab at this. Got something working, and
verified it locally, but I'm unsure of how maintainable this is as I don't have
any packaging experience with JS/TS codebases

---

DeepSeek Harness (dsh), a plugin-based AI agent harness CLI with a web UI,
built from the pnpm 11 monorepo.

These are the original steps I went through,

- init at 0.1.0-rc.7
  The whole tree is shipped to $out/libexec/dsh because the CLI resolves
        workspace packages in-tree at runtime (linkWorkspacePackages). Scoped links
        from node_modules/.pnpm are mirrored into the root node_modules so the
        loader's bare import() of workspace specifiers resolves anywhere in the tree,
        and the wrapper passes --expose-internals as required by the HMR service and
        internal module loader.

- use makeBinaryWrapper
  Faster compiled wrapper instead of the shell-based makeWrapper; flag handling
        is equivalent since --add-flags is whitespace-split.

- narrow platforms and improve meta
  Only x86_64-linux has been verified (the optional binary packages that get
        dropped are x86-64 only); narrow platforms to match. Replace the marketing
        tagline in description with a factual one-liner and move the tagline into
        longDescription.

- add install check and boot smoke tests
  Run `dsh --version` in installCheckPhase on every build, and add
        passthru.tests: a testVersion check plus a web-boot test that boots the web
        profile and verifies it serves HTML, guarding the loader's bare import() of
        workspace specifiers and the --expose-internals requirement.

- fix platforms expression
  lib.platforms.x86_64-linux does not exist; use the literal single-platform
        list, as is conventional for x86_64-only packages.

- add nix-update-script support
  Tested with a fake rc.6 -> rc.7 upgrade

- ran nix-update-script to get to 0.1.1-rc.2

- get the full git repo to allow the build to stamp its hash
  Currently a temporary file with the commit hash is written to avoid having
        `git` as a build-time dependency.

- set build profile to 'official' to avoid Local Build + commit hash stamp

- ran nix-update-script to get to 0.1.5-rc.2

- Marked "aarch64-linux" as a supported platform

- ran nix-update-script to get to 0.1.6-alpha.1

- Improved test. Thanks to @tlvince
  - Avoid trying to open a browser
        - Use the session cookies

- Rebased onto fresh upstream/master
---
 pkgs/by-name/de/deepseek-harness/package.nix | 182 +++++++++++++++++++
 1 file changed, 182 insertions(+)
 create mode 100644 pkgs/by-name/de/deepseek-harness/package.nix

diff --git a/pkgs/by-name/de/deepseek-harness/package.nix b/pkgs/by-name/de/deepseek-harness/package.nix
new file mode 100644
index 000000000000..a4d3c14d04ab
--- /dev/null
+++ b/pkgs/by-name/de/deepseek-harness/package.nix
@@ -0,0 +1,182 @@
+{
+  lib,
+  stdenv,
+  curl,
+  fetchFromGitHub,
+  fetchPnpmDeps,
+  makeBinaryWrapper,
+  nodejs_24,
+  pnpm_11,
+  pnpmBuildHook,
+  pnpmConfigHook,
+  runCommand,
+  nix-update-script,
+  testers,
+  ...
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "deepseek-harness";
+  version = "0.1.6-alpha.1";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "deepseek-ai";
+    repo = "deepseek-harness";
+    rev = "dsh-v${finalAttrs.version}";
+    hash = "sha256-EmbNOCPjdwY9Jv9ZzFwBIaNdPDC4kantCq0dHunonTQ=";
+
+    # Capture the commit hash at fetch time to avoid git build dependency
+    leaveDotGit = true;
+    postFetch = ''
+      cd $out
+      git rev-parse HEAD > .git-commit
+      rm -rf .git
+    '';
+  };
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    pnpm = pnpm_11;
+    fetcherVersion = 4;
+    hash = "sha256-DNGGgnec3hFUs3LDorlUGzzgRT88i33y8TqyXfoXVnY=n";
+  };
+
+  nativeBuildInputs = [
+    nodejs_24
+    pnpmConfigHook
+    pnpmBuildHook
+    pnpm_11
+    makeBinaryWrapper
+  ];
+
+  preBuild = ''
+    export DSH_CLIENT_COMMIT_HASH=$(cat $src/.git-commit)
+    export DSH_CLIENT_BUILD_PROFILE="official";
+  '';
+
+  # The root 'build' script runs both 'build:lib' and 'build:web'
+  # pnpmBuildHook runs 'pnpm run build' by default
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/libexec/dsh
+    cp -r . $out/libexec/dsh/
+
+    # The .git-commit marker only feeds the build-time commit stamp.
+    rm -f $out/libexec/dsh/.git-commit
+
+    # The whole tree is shipped because workspace packages resolve in-tree via
+    # linkWorkspacePackages; dev/test/doc files come along for the ride.
+
+    # Optional cross-platform binary packages leave dangling symlinks in
+    # node_modules/.pnpm; drop them so the fixup phase passes.
+    find $out/libexec/dsh/node_modules/.pnpm -type l ! -exec test -e {} \; -delete
+
+    # pnpm only links workspace packages into each dependent package's own
+    # node_modules, so the loader's bare `import(name)` (vendor/loader) cannot
+    # resolve workspace specifiers from its own directory. Mirror the virtual
+    # store's scoped packages into the root node_modules so bare specifiers
+    # resolve anywhere in the tree. This relies on `linkWorkspacePackages: true`
+    # in upstream's pnpm-workspace.yaml, which is what places workspace
+    # packages under .pnpm/node_modules at all.
+    shopt -s nullglob
+    store_scopes=("$out/libexec/dsh/node_modules/.pnpm/node_modules/"@*/)
+    for scope in "''${store_scopes[@]}"; do
+      scope_name=$(basename "$scope")
+      mkdir -p "$out/libexec/dsh/node_modules/$scope_name"
+      for pkg in "$scope"*; do
+        # -n: do not dereference an existing symlink-to-dir (e.g. the root
+        # devDep dsh-tool-session-query) when replacing it.
+        ln -sfn "../.pnpm/node_modules/$scope_name/$(basename "$pkg")" \
+          "$out/libexec/dsh/node_modules/$scope_name/$(basename "$pkg")"
+      done
+    done
+
+    # --expose-internals is required by the HMR service and the loader's
+    # internal module loader; it must precede the script path so it lands in
+    # process.execArgv. Depends on Node internals, not a stable API.
+    makeBinaryWrapper ${nodejs_24}/bin/node $out/bin/dsh \
+      --add-flags "--expose-internals $out/libexec/dsh/apps/cli/lib/bin.js"
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    export HOME=$TMPDIR
+    $out/bin/dsh --version
+  '';
+
+  passthru = {
+    updateScript = nix-update-script {
+      # TODO: Drop after 1.0
+      extraArgs = [
+        "--version"
+        "unstable"
+      ];
+    };
+    tests = {
+      version = testers.testVersion { package = finalAttrs.finalPackage; };
+
+      # Boots the web profile and verifies the server actually serves. Guards the
+      # fragile parts: the loader's bare import() of workspace specifiers and the
+      # --expose-internals requirement.
+      web-boot = runCommand "deepseek-harness-web-boot" { nativeBuildInputs = [ curl ]; } ''
+        export HOME=$TMPDIR
+
+        echo "Running deepseek-harness..."
+        ${finalAttrs.finalPackage}/bin/dsh --profile web --no-open >server.log 2>&1 &
+        pid=$!
+        trap 'kill $pid 2>/dev/null || true' EXIT
+
+        # Find the serving url with the session cookie
+        for i in $(seq 1 30); do
+          if launch_url=$(grep -o 'http://127.0.0.1:3080/?token=[^[:space:]]*' server.log); then
+            break
+          fi
+          sleep 1
+        done
+        if [ -z "''${launch_url:-}" ]; then
+          echo "dsh web profile failed to print the authenticated launch URL" >&2
+          cat server.log >&2
+          exit 1
+        fi
+        echo "✓ Found launch URL on server logs ($launch_url)"
+
+        # Verify we get a seemingly valid page served.
+        if ! curl -fsSL -c cookies.txt "$launch_url" >page.html 2>curl.log \
+          || ! grep -q '<!doctype html>' page.html; then
+          echo "dsh web profile failed to serve the index via the launch token" >&2
+          cat curl.log >&2
+          cat server.log >&2
+          exit 1
+        fi
+        echo "✓ Found seemingly valid HTML on it"
+
+        touch $out
+      '';
+    };
+  };
+
+  meta = {
+    description = "AI agent harness with a plugin-based architecture";
+    longDescription = ''
+      DeepSeek Harness (dsh) is a self-hosted AI agent harness built around a
+      plugin architecture — "Everything is a Plugin". It ships a CLI and a web
+      UI and is extended through workspace plugins.
+    '';
+    homepage = "https://github.com/deepseek-ai/deepseek-harness";
+    license = lib.licenses.mit;
+
+    mainProgram = "dsh";
+
+    platforms = [
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
+    maintainers = with lib.maintainers; [ Dietr1ch ];
+  };
+})
