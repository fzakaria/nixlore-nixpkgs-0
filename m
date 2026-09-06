From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pronounscc: init at 0-unstable-2026-06-05
Date: Sun, 06 Sep 2026 05:58:36 +0000
Message-ID: <560434.patch.3a3cda3d421c@nixpkgs.nixlore.dev>
In-Reply-To: <560434@nixpkgs.nixlore.dev>
References: <560434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560434/commits/3a3cda3d421c7c01cb051b41327d8e4a0cb8b201
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6-luna)
---
 pkgs/by-name/pr/pronounscc/package.nix | 151 +++++++++++++++++++++++++
 1 file changed, 151 insertions(+)
 create mode 100644 pkgs/by-name/pr/pronounscc/package.nix

diff --git a/pkgs/by-name/pr/pronounscc/package.nix b/pkgs/by-name/pr/pronounscc/package.nix
new file mode 100644
index 000000000000..cc4cea55b73d
--- /dev/null
+++ b/pkgs/by-name/pr/pronounscc/package.nix
@@ -0,0 +1,151 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromCodeberg,
+  fetchPnpmDeps,
+  makeWrapper,
+  nixosTests,
+  nix-update-script,
+  nodejs,
+  pkg-config,
+  pnpm_10,
+  pnpmConfigHook,
+  testers,
+  vips,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "pronounscc";
+  version = "0-unstable-2026-06-05";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  # pnpmConfigHook is needed for the frontend build, but must not run while
+  # buildGoModule is creating its separate Go vendor derivation.
+  overrideModAttrs = _: {
+    dontPnpmConfigure = true;
+    preBuild = "";
+  };
+
+  outputs = [
+    "out"
+    "doc"
+  ];
+
+  # Latest tag is v0.6.4 (2025-09); main is ahead, so track commit on main branch.
+  src = fetchFromCodeberg {
+    owner = "pronounscc";
+    repo = "pronouns.cc";
+    rev = "e4a83a8534abf160d6c280b1706ef770a62670bb";
+    hash = "sha256-qAorGWCUNRATtLgHw7EjDAP7DtNwLqAfev0K+Ncy8M8=";
+  };
+
+  vendorHash = "sha256-trnua0ZdHgLEGhPAh8nqeLF9uGJDZvQsC/YaB4ByPM0=";
+  proxyVendor = true;
+
+  pnpmWorkspaces = [ "pronouns-fe" ];
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    pnpmWorkspaces = [ "pronouns-fe" ];
+    pnpm = pnpm_10;
+    fetcherVersion = 3;
+    hash = "sha256-y+r5kzAPg1MFmRWF7ZlLsrE2lK8zDW5c6RtSEJvqdnY=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    nodejs
+    pkg-config
+    pnpm_10
+    pnpmConfigHook
+  ];
+  buildInputs = [ vips ];
+
+  env = {
+    CGO_ENABLED = 1;
+    NODE_ENV = "production";
+    # SvelteKit build-time public/private env stubs.  Public values are
+    # compiled into the frontend; empty values intentionally make API/media
+    # URLs same-origin
+    PUBLIC_BASE_URL = "";
+    PUBLIC_HCAPTCHA_SITEKEY = "";
+    PUBLIC_MEDIA_URL = "";
+    PUBLIC_SHORT_BASE = "";
+    PRIVATE_ASSETS_PREFIX = "";
+    PRIVATE_SENTRY_DSN = "";
+  };
+
+  postPatch = ''
+    substituteInPlace frontend/svelte.config.js \
+      --replace-fail 'child_process.execSync("git describe --tags --long --always").toString().trim()' '"${finalAttrs.version}"'
+
+    substituteInPlace frontend/src/lib/api/fetch.ts \
+      --replace-fail 'import { userStore } from "$lib/store";' $'import { userStore } from "$lib/store";\n\nconst API_ROOT =\n  import.meta.env.SSR &&\n  typeof process !== "undefined" &&\n  process.env.PRONOUNSCC_INTERNAL_API_URL\n    ? process.env.PRONOUNSCC_INTERNAL_API_URL\n    : `''${PUBLIC_BASE_URL}/api`;'
+
+    substituteInPlace frontend/src/lib/api/fetch.ts \
+      --replace-fail '`''${PUBLIC_BASE_URL}/api/v''${version || 1}''${path}`' '`''${API_ROOT}/v''${version || 1}''${path}`'
+
+    substituteInPlace scripts/{cleandb,migrate,seeddb,snowflakes}/main.go \
+      --replace-fail $'err := godotenv.Load()\n\tif err != nil {' \
+                     $'err := godotenv.Load()\n\tif err != nil && !os.IsNotExist(err) {'
+  '';
+
+  preBuild = ''
+    go generate ./...
+    pnpm --dir frontend build
+  '';
+
+  subPackages = [ "." ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X codeberg.org/pronounscc/pronouns.cc/backend/server.Revision=${
+      lib.substring 0 7 finalAttrs.src.rev
+    }"
+    "-X codeberg.org/pronounscc/pronouns.cc/backend/server.Tag=${finalAttrs.version}"
+  ];
+
+  postInstall = ''
+    pnpm --filter pronouns-fe --prod deploy --offline \
+      --config.inject-workspace-packages=true frontend-deploy
+
+    install -d "$out/share/pronounscc/frontend"
+    cp -r frontend-deploy/{build,node_modules,package.json} \
+      "$out/share/pronounscc/frontend/"
+    makeWrapper ${lib.getExe nodejs} $out/bin/pronounscc-frontend \
+      --add-flags "$out/share/pronounscc/frontend/build/index.js" \
+      --chdir "$out/share/pronounscc/frontend" \
+      --set NODE_ENV production
+
+    install -Dm644 LICENSE $out/share/licenses/pronounscc/LICENSE
+    install -Dm644 README.md docs/self-hosting.md -t $doc/share/doc/pronounscc
+    install -Dm644 docs/config-examples/* -t $doc/share/doc/pronounscc/config-examples
+  '';
+
+  passthru = {
+    tests = {
+      inherit (nixosTests) pronounscc;
+      version = testers.testVersion { package = finalAttrs.finalPackage; };
+    };
+    updateScript = nix-update-script {
+      extraArgs = [ "--version=branch=main" ];
+    };
+  };
+
+  meta = {
+    description = "Website for sharing names and pronouns";
+    longDescription = ''
+      pronouns.cc lets users create shareable pages listing their names,
+      pronouns, and related preferences. This package builds the Go backend
+      and SvelteKit frontend together.
+    '';
+    homepage = "https://codeberg.org/pronounscc/pronouns.cc";
+    changelog = "https://codeberg.org/pronounscc/pronouns.cc/commits/branch/main";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ philocalyst ];
+    mainProgram = "pronouns.cc";
+    platforms = lib.platforms.linux;
+  };
+})
