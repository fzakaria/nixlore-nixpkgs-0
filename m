From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] bulwark: init at 1.9.2
Date: Fri, 27 Mar 2026 18:59:53 +0000
Message-ID: <504200.patch.de78ca592b4d@nixpkgs.nixlore.dev>
In-Reply-To: <504200@nixpkgs.nixlore.dev>
References: <504200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504200/commits/de78ca592b4d84753dfdf1bbf303aa8f933770a1
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bulwark/01-localfont.patch | 31 +++++++++
 pkgs/by-name/bu/bulwark/package.nix        | 81 ++++++++++++++++++++++
 2 files changed, 112 insertions(+)
 create mode 100644 pkgs/by-name/bu/bulwark/01-localfont.patch
 create mode 100644 pkgs/by-name/bu/bulwark/package.nix

diff --git a/pkgs/by-name/bu/bulwark/01-localfont.patch b/pkgs/by-name/bu/bulwark/01-localfont.patch
new file mode 100644
index 000000000000..4533452c633b
--- /dev/null
+++ b/pkgs/by-name/bu/bulwark/01-localfont.patch
@@ -0,0 +1,31 @@
+diff --git a/app/(main)/layout.tsx b/app/(main)/layout.tsx
+index a8af157f..9d54eb7b 100644
+--- a/app/(main)/layout.tsx
++++ b/app/(main)/layout.tsx
+@@ -1,6 +1,6 @@
+ import type { Metadata, Viewport } from "next";
+ import { getLocaleDirection } from "@/i18n/direction";
+-import { Geist, Geist_Mono } from "next/font/google";
++import localFont from "next/font/local";
+ import { headers } from "next/headers";
+ import { getLocale, getTranslations } from "next-intl/server";
+ import { ServiceWorkerRegistration } from "@/components/service-worker-registration";
+@@ -26,14 +26,14 @@ async function resolveRequestLocale(): Promise<string> {
+   return seg ?? (await getLocale());
+ }
+ 
+-const geistSans = Geist({
++const geistSans = localFont({
++  src: '../fonts/Geist.ttf',
+   variable: "--font-geist-sans",
+-  subsets: ["latin"],
+ });
+ 
+-const geistMono = Geist_Mono({
++const geistMono = localFont({
++  src: '../fonts/Geist.ttf',
+   variable: "--font-geist-mono",
+-  subsets: ["latin"],
+ });
+ 
+ export const viewport: Viewport = {
diff --git a/pkgs/by-name/bu/bulwark/package.nix b/pkgs/by-name/bu/bulwark/package.nix
new file mode 100644
index 000000000000..1db44e0a9de3
--- /dev/null
+++ b/pkgs/by-name/bu/bulwark/package.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  google-fonts,
+  nodejs,
+  nix-update-script,
+}:
+buildNpmPackage (finalAttrs: {
+  pname = "bulwark";
+  version = "1.9.2";
+
+  src = fetchFromGitHub {
+    owner = "bulwarkmail";
+    repo = "webmail";
+    tag = finalAttrs.version;
+    hash = "sha256-HWDBwOZ84wbT+tUBTeSyD/4y8RJUbdL15BofXPdIT1Q=";
+    leaveDotGit = true;
+    postFetch = ''
+      cd "$out"
+      git rev-parse --short HEAD > $out/COMMIT
+      find "$out" -name .git -print0 | xargs -0 rm -rf
+    '';
+  };
+  npmDepsHash = "sha256-pNA8Kl1ZsblsMRZyqiLx07MPec4fPnJJqJs0gbLfNaA=";
+
+  strictDeps = true;
+
+  patches = [ ./01-localfont.patch ];
+
+  configurePhase = ''
+    runHook preConfigure
+
+    mkdir -p app/fonts
+    cp "${
+      google-fonts.override { fonts = [ "Geist" ]; }
+    }/share/fonts/truetype/Geist[wght].ttf" app/fonts/Geist.ttf
+    cp "${
+      google-fonts.override { fonts = [ "GeistMono" ]; }
+    }/share/fonts/truetype/GeistMono[wght].ttf" app/fonts/GeistMono.ttf
+
+    runHook postConfigure
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    NEXT_TELEMETRY_DISABLED=1 GIT_COMMIT=$(cat COMMIT) node_modules/.bin/next build --webpack
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    cp -R .next/standalone/. $out/
+    cp -R public $out/public
+    cp -R .next/static $out/.next/static
+
+    makeWrapper ${nodejs}/bin/node $out/bin/bulwark \
+      --add-flags "$out/server.js" \
+      --set NODE_ENV production \
+      --set NEXT_TELEMETRY_DISABLED 1
+
+    runHook postInstall
+  '';
+
+  __structuredAttrs = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Modern, self-hosted webmail client for Stalwart Mail Server";
+    homepage = "https://bulwarkmail.org";
+    changelog = "https://github.com/bulwarkmail/webmail/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ Cameo007 ];
+    mainProgram = "bulwark";
+  };
+})
