From: "Byte Flavour" <synapse@byteflavour.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] zitadel-login: init at 4.20.3
Date: Mon, 07 Sep 2026 21:39:47 +0000
Message-ID: <561044.patch.b8fa479ce233@nixpkgs.nixlore.dev>
In-Reply-To: <561044@nixpkgs.nixlore.dev>
References: <561044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561044/commits/b8fa479ce23357b8749dbec002c10e6a257edade
X-GitHub-Login: byteflavour
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Login V2 (apps/login): the Next.js frontend that became the default
login flow in ZITADEL 3.x/4.x, and which did not exist as a separate
unit in 2.71.7.

It gets its own top-level package rather than riding along on zitadel
because that is what it is upstream too: its own release tarball
(zitadel-login.tar.gz), its own container image, its own Dockerfile,
and at runtime a standalone HTTP server on its own port that talks to
the API server over ZITADEL_API_URL with a service-user PAT. A NixOS
module deploying it as its own systemd unit needs a first-class
pkgs.zitadel-login to point at, and an operator who turns Login V2 off
(ZITADEL_DEFAULTINSTANCE_FEATURES_LOGINV2_REQUIRED=false, falling back
to the Login V1 UI embedded in the Go binary) should not have to build
a Next.js app to get the API server. Neither build pulls in the other:
zitadel's build graph contains nothing of the login app, and
zitadel-login's contains neither the Go binary nor the console, nor
their code generation.

Built in Next.js standalone output mode, with a small wrapper binary
matching upstream's Docker entrypoint shape (`node apps/login/server.js`
from the bundle root).

next/font/google fetches fonts.googleapis.com at build time and Next
16/Turbopack errors out instead of degrading gracefully;
login-use-local-lato-font.patch switches it to next/font/local against
nixpkgs' lato.

What zitadel-login shares with zitadel it takes from the zitadel
package rather than building it a second time: the source pin
(`inherit (zitadel) src version;`), which keeps the two version-matched
and a bump in one place, and the generated packages/zitadel-proto
(zitadel.protoPackageGenerated), which both apps consume unchanged.
Building that package brings in the descriptor set it is generated
from and the pnpm store it is generated with. The login app's own pnpm
store is the one thing kept separate, because it needs different
workspace packages out of the repository-wide pnpm-lock.yaml than the
console does.

Verified at runtime, not just compiled: started as a standalone Next.js
server against a running zitadel 4.20.3 (throwaway PostgreSQL 16,
first-instance service-user PAT via ZITADEL_SERVICE_USER_TOKEN).
`/ui/v2/login/loginname` -> 200, 39 kB, rendering the real page
(<title>Welcome back!</title>, its next/static chunks, and the locally
patched Lato font).

meta.maintainers: byteflavour, sole maintainer of this new package.

Assisted-by: Claude Code (Anthropic); primary model Claude Opus 5,
orchestrated by Claude Sonnet 5
Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../login-use-local-lato-font.patch           |  23 ++++
 pkgs/by-name/zi/zitadel-login/package.nix     | 118 ++++++++++++++++++
 2 files changed, 141 insertions(+)
 create mode 100644 pkgs/by-name/zi/zitadel-login/login-use-local-lato-font.patch
 create mode 100644 pkgs/by-name/zi/zitadel-login/package.nix

diff --git a/pkgs/by-name/zi/zitadel-login/login-use-local-lato-font.patch b/pkgs/by-name/zi/zitadel-login/login-use-local-lato-font.patch
new file mode 100644
index 000000000000..845fe05d0c1a
--- /dev/null
+++ b/pkgs/by-name/zi/zitadel-login/login-use-local-lato-font.patch
@@ -0,0 +1,23 @@
+--- a/apps/login/src/app/(login)/layout.tsx
++++ b/apps/login/src/app/(login)/layout.tsx
+@@ -12,13 +12,16 @@ import { getAllowedLanguages } from "@/lib/zitadel";
+ import * as Tooltip from "@radix-ui/react-tooltip";
+ import type { Metadata } from "next";
+ import { getTranslations } from "next-intl/server";
+-import { Lato } from "next/font/google";
++import localFont from "next/font/local";
+ import { headers } from "next/headers";
+ import React, { Suspense } from "react";
+ 
+-const lato = Lato({
+-  weight: ["400", "700", "900"],
+-  subsets: ["latin"],
++const lato = localFont({
++  src: [
++    { path: "./fonts/Lato-Regular.ttf", weight: "400", style: "normal" },
++    { path: "./fonts/Lato-Bold.ttf", weight: "700", style: "normal" },
++    { path: "./fonts/Lato-Black.ttf", weight: "900", style: "normal" },
++  ],
+ });
+ 
+ export async function generateMetadata(): Promise<Metadata> {
diff --git a/pkgs/by-name/zi/zitadel-login/package.nix b/pkgs/by-name/zi/zitadel-login/package.nix
new file mode 100644
index 000000000000..da82df1e60b2
--- /dev/null
+++ b/pkgs/by-name/zi/zitadel-login/package.nix
@@ -0,0 +1,118 @@
+{
+  fetchPnpmDeps,
+  lib,
+  stdenv,
+
+  lato,
+  makeWrapper,
+  nodejs,
+  pnpm_10,
+  pnpmConfigHook,
+
+  # Login V2 is built and deployed independently of the API server, but from
+  # the same source at the same version. The source pin and the generated
+  # packages/zitadel-proto are taken from there.
+  zitadel,
+}:
+
+let
+  pnpm = pnpm_10;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "zitadel-login";
+  inherit (zitadel) src version;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # The login app needs different workspace packages out of the
+  # repository-wide pnpm-lock.yaml than the console does, so this store is its
+  # own rather than zitadel's.
+  pnpmWorkspaces = [
+    "@zitadel/client"
+    "@zitadel/login"
+    "@zitadel/proto"
+  ];
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      pnpmWorkspaces
+      ;
+    inherit pnpm;
+    fetcherVersion = 4;
+    hash = "sha256-qxj789BRq1PO5i7KmiSuShyXateUzTQiYqiwb8Udur0=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    nodejs
+    pnpm
+    pnpmConfigHook
+  ];
+
+  env = {
+    NODE_OPTIONS = "--max-old-space-size=8192";
+    NEXT_TELEMETRY_DISABLED = "1";
+  };
+
+  # `next/font/google` downloads Lato from fonts.googleapis.com at build time,
+  # which cannot work in the sandbox. Serve the same font from nixpkgs instead.
+  patches = [ ./login-use-local-lato-font.patch ];
+
+  postPatch = ''
+    mkdir -p 'apps/login/src/app/(login)/fonts'
+    install -m644 ${lato}/share/fonts/lato/Lato-{Regular,Bold,Black}.ttf \
+      'apps/login/src/app/(login)/fonts/'
+  '';
+
+  preBuild = ''
+    cp -r ${zitadel.protoPackageGenerated}/* packages/zitadel-proto/
+    chmod -R u+w packages/zitadel-proto
+  '';
+
+  # Upstream builds this with the `build` target in apps/login/project.json,
+  # which nx.json's targetDefaults make depend on the builds of the workspace
+  # packages it uses.
+  buildPhase = ''
+    runHook preBuild
+
+    pushd packages/zitadel-client
+    pnpm run build
+    popd
+
+    pushd apps/login
+    pnpm run build
+    popd
+
+    runHook postBuild
+  '';
+
+  # The Next.js standalone bundle expects to be run from its own root, the way
+  # apps/login/Dockerfile does (`node apps/login/server.js`).
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/zitadel-login
+    cp -r apps/login/.next/standalone/. $out/share/zitadel-login/
+
+    makeWrapper ${lib.getExe' nodejs "node"} $out/bin/zitadel-login \
+      --chdir $out/share/zitadel-login \
+      --add-flags $out/share/zitadel-login/apps/login/server.js
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Login UI (v2) for the ZITADEL identity and access management platform";
+    homepage = "https://zitadel.com/";
+    downloadPage = "https://github.com/zitadel/zitadel/releases";
+    # apps/login/ is MIT-licensed (LICENSING.md, apps/login/LICENSE)
+    license = lib.licenses.mit;
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    maintainers = [ lib.maintainers.byteflavour ];
+    mainProgram = "zitadel-login";
+  };
+})
