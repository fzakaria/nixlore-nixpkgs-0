From: "Alberto Barradas" <abcsds@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kanbn: init at 0.6.0
Date: Mon, 20 Jul 2026 13:24:03 +0000
Message-ID: <543850.patch.e96514f5dbdb@nixpkgs.nixlore.dev>
In-Reply-To: <543850@nixpkgs.nixlore.dev>
References: <543850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543850/commits/e96514f5dbdb1ac594ae5048394cbff7b8cf93e1
X-GitHub-Login: abcsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kan (https://kan.bn) is an open-source Trello/Asana/Jira alternative
written in TypeScript and built as a Next.js + tRPC standalone server
backed by PostgreSQL.

The derivation builds the pnpm monorepo's apps/web target in standalone
mode, ships the drizzle migrations as a second runnable so operators can
run them out-of-band, and exposes the two as `kanbn` and `kanbn-migrate`
binaries. Two patches restore a bundled TTF font (the build sandbox can't
reach next/font/google) and anchor the self-hosted login redirect on
NEXT_PUBLIC_BASE_URL.

Assisted-by: Claude Code (Claude Opus 4.8)
---
 pkgs/by-name/ka/kanbn/package.nix             | 154 ++++++++++++++++++
 .../respect-base-url-in-login-redirect.patch  |  22 +++
 .../kanbn/use-local-plus-jakarta-sans.patch   |  29 ++++
 3 files changed, 205 insertions(+)
 create mode 100644 pkgs/by-name/ka/kanbn/package.nix
 create mode 100644 pkgs/by-name/ka/kanbn/respect-base-url-in-login-redirect.patch
 create mode 100644 pkgs/by-name/ka/kanbn/use-local-plus-jakarta-sans.patch

diff --git a/pkgs/by-name/ka/kanbn/package.nix b/pkgs/by-name/ka/kanbn/package.nix
new file mode 100644
index 000000000000..8bd9f9fe47f3
--- /dev/null
+++ b/pkgs/by-name/ka/kanbn/package.nix
@@ -0,0 +1,154 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+  nixosTests,
+  nodejs_24,
+  pnpm_10,
+  fetchPnpmDeps,
+  pnpmConfigHook,
+  makeWrapper,
+  plus-jakarta-sans,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "kanbn";
+  version = "0.6.0";
+
+  src = fetchFromGitHub {
+    owner = "kanbn";
+    repo = "kan";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-I3jcCfvqSCTxbi3mfFb/ocRchz2jSBP/hQYUwtyYF+c=";
+  };
+
+  patches = [
+    ./respect-base-url-in-login-redirect.patch
+    ./use-local-plus-jakarta-sans.patch
+  ];
+
+  postPatch = ''
+    # use-local-plus-jakarta-sans.patch switches _app.tsx from next/font/google
+    # to next/font/local; drop the TTF it references next to the source.
+    mkdir -p apps/web/src/fonts
+    cp ${plus-jakarta-sans}/share/fonts/truetype/PlusJakartaSans-Regular.ttf \
+      apps/web/src/fonts/PlusJakartaSans.ttf
+
+    # Widen engines.pnpm ("^9.14.2") so the bundled pnpm (>=10) is accepted;
+    # the v9 lockfile is read unchanged. Mirrors fetchPnpmDeps.prePnpmInstall.
+    sed -i -E 's/("pnpm": ")\^?[0-9][^"]*(")/\1>=9\2/' package.json
+  '';
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    nodejs_24
+    pnpm_10
+    pnpmConfigHook
+    makeWrapper
+  ];
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    pnpm = pnpm_10;
+    fetcherVersion = 3;
+    # Upstream pins engines.pnpm to "^9.14.2"; nixpkgs only ships supported
+    # (non-EOL) pnpm from 10 onwards, which reads the v9 lockfile fine. Widen
+    # the engine range so install does not hard-fail on the major mismatch.
+    prePnpmInstall = ''
+      sed -i -E 's/("pnpm": ")\^?[0-9][^"]*(")/\1>=9\2/' package.json
+    '';
+    hash = "sha256-usaG3PaEB8J5adutSGM0u3RVbN6UyacebNQYnkhDMaM=";
+  };
+
+  env = {
+    # Force the standalone Next.js output, matching the upstream Dockerfile.
+    NEXT_PUBLIC_USE_STANDALONE_OUTPUT = "true";
+    NEXT_PUBLIC_APP_VERSION = finalAttrs.version;
+    CI = "true";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    pushd apps/web
+    pnpm exec next build --turbopack
+    popd
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/doc/kanbn
+    cp README.md LICENSE $out/share/doc/kanbn/ || true
+
+    LIB=$out/lib/kanbn
+    mkdir -p $LIB
+
+    # --- Web (Next.js standalone) -------------------------------------------
+    # Layout matches what apps/web/bootstrap.cjs expects: it requires
+    # ./apps/web/server.js relative to its own location and writes to
+    # ./apps/web/public/__ENV.js .
+    mkdir -p $LIB/web
+    cp -a apps/web/.next/standalone/. $LIB/web/
+    mkdir -p $LIB/web/apps/web/.next
+    cp -a apps/web/.next/static $LIB/web/apps/web/.next/static
+    cp -a apps/web/public $LIB/web/apps/web/public
+    cp apps/web/bootstrap.cjs $LIB/web/bootstrap.cjs
+
+    # --- DB migrations ------------------------------------------------------
+    # Ship the drizzle config + migrations together with the relevant
+    # node_modules so `drizzle-kit migrate` can run at deploy time.
+    mkdir -p $LIB/db
+    cp packages/db/drizzle.config.ts $LIB/db/
+    cp -a packages/db/migrations $LIB/db/migrations
+    cp -a packages/db/src $LIB/db/src
+    cp -a node_modules $LIB/db/node_modules
+
+    # --- Wrappers -----------------------------------------------------------
+    mkdir -p $out/bin
+
+    makeWrapper ${lib.getExe nodejs_24} $out/bin/kanbn \
+      --add-flags "$LIB/web/bootstrap.cjs" \
+      --set-default HOSTNAME "0.0.0.0" \
+      --set-default PORT "3000" \
+      --set NODE_ENV "production"
+
+    makeWrapper ${lib.getExe nodejs_24} $out/bin/kanbn-migrate \
+      --add-flags "$LIB/db/node_modules/.bin/drizzle-kit" \
+      --add-flags "migrate" \
+      --chdir "$LIB/db"
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    # Drop large build-only dependencies that are not needed at runtime by
+    # the standalone server.
+    rm -rf $out/lib/kanbn/db/node_modules/{@next,next,@swc,turbo,@turbo} || true
+    # Remove broken symlinks left over from pruning.
+    find $out/lib/kanbn -type l ! -exec test -e {} \; -delete
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = { inherit (nixosTests) kanbn; };
+  };
+
+  meta = {
+    description = "Open source alternative to Trello, Asana and Jira";
+    homepage = "https://kan.bn";
+    changelog = "https://github.com/kanbn/kan/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [
+      abcsds
+      mkg20001
+    ];
+    mainProgram = "kanbn";
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/ka/kanbn/respect-base-url-in-login-redirect.patch b/pkgs/by-name/ka/kanbn/respect-base-url-in-login-redirect.patch
new file mode 100644
index 000000000000..77ca7411c813
--- /dev/null
+++ b/pkgs/by-name/ka/kanbn/respect-base-url-in-login-redirect.patch
@@ -0,0 +1,22 @@
+Anchor the "/" -> "/login" redirect on NEXT_PUBLIC_BASE_URL when it is set.
+
+Upstream builds the redirect URL from `request.url`, which yields a *relative*
+`Location` header. Browsers then resolve that against whatever host the client
+typed (often localhost), so a request via the public hostname can end up on
+localhost behind a reverse proxy. When NEXT_PUBLIC_BASE_URL is set we always
+emit an absolute URL pointing at the configured public origin.
+
+--- a/apps/web/src/middleware.ts
++++ b/apps/web/src/middleware.ts
+@@ -5,7 +5,10 @@
+ export function middleware(request: NextRequest) {
+   if (request.nextUrl.pathname === "/") {
+     if (env("NEXT_PUBLIC_KAN_ENV") !== "cloud") {
+-      const loginUrl = new URL("/login", request.url);
++      const loginUrl = new URL(
++        "/login",
++        env("NEXT_PUBLIC_BASE_URL") ?? request.url,
++      );
+       return NextResponse.redirect(loginUrl);
+     }
+   }
diff --git a/pkgs/by-name/ka/kanbn/use-local-plus-jakarta-sans.patch b/pkgs/by-name/ka/kanbn/use-local-plus-jakarta-sans.patch
new file mode 100644
index 000000000000..49c5e55bc29d
--- /dev/null
+++ b/pkgs/by-name/ka/kanbn/use-local-plus-jakarta-sans.patch
@@ -0,0 +1,29 @@
+Load Plus Jakarta Sans from a local TTF instead of next/font/google.
+
+The Nix build sandbox has no network access, so the default `next/font/google`
+call fails during `next build`. Swap it for `next/font/local` and reference a
+TTF that the package's postPatch drops into `apps/web/src/fonts/` from the
+plus-jakarta-sans nixpkg.
+
+--- a/apps/web/src/pages/_app.tsx
++++ b/apps/web/src/pages/_app.tsx
+@@ -4,7 +4,7 @@
+ import type { NextPage, Viewport } from "next";
+ import type { AppProps, AppType } from "next/app";
+ import type { ReactElement, ReactNode } from "react";
+-import { Plus_Jakarta_Sans } from "next/font/google";
++import localFont from "next/font/local";
+ import Script from "next/script";
+ import { env } from "next-runtime-env";
+ import { ThemeProvider } from "next-themes";
+@@ -19,8 +19,8 @@
+ import { PopupProvider } from "~/providers/popup";
+ import { api } from "~/utils/api";
+
+-const jakarta = Plus_Jakarta_Sans({
+-  subsets: ["latin"],
++const jakarta = localFont({
++  src: "../fonts/PlusJakartaSans.ttf",
+   display: "swap",
+ });
+
