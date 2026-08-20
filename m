From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bulwark-webmail: init at 1.8.1
Date: Thu, 20 Aug 2026 13:16:49 +0000
Message-ID: <554698.patch.f4241a6fb90e@nixpkgs.nixlore.dev>
In-Reply-To: <554698@nixpkgs.nixlore.dev>
References: <554698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554698/commits/f4241a6fb90edf508f7c1ec07e82d268286977a4
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 .../bu/bulwark-webmail/font-lookup.patch      | 31 ++++++++++++
 pkgs/by-name/bu/bulwark-webmail/package.nix   | 47 +++++++++++++++++++
 2 files changed, 78 insertions(+)
 create mode 100644 pkgs/by-name/bu/bulwark-webmail/font-lookup.patch
 create mode 100644 pkgs/by-name/bu/bulwark-webmail/package.nix

diff --git a/pkgs/by-name/bu/bulwark-webmail/font-lookup.patch b/pkgs/by-name/bu/bulwark-webmail/font-lookup.patch
new file mode 100644
index 000000000000..149eb9e9058f
--- /dev/null
+++ b/pkgs/by-name/bu/bulwark-webmail/font-lookup.patch
@@ -0,0 +1,31 @@
+diff --git a/app/(main)/layout.tsx b/app/(main)/layout.tsx
+index efa470c4..4320f983 100644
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
+@@ -29,14 +29,14 @@ async function resolveRequestLocale(): Promise<string> {
+   return seg ?? (await getLocale());
+ }
+ 
+-const geistSans = Geist({
++const geistSans = localFont({
++  src: '../../Geist-Regular.otf',
+   variable: "--font-geist-sans",
+-  subsets: ["latin"],
+ });
+ 
+-const geistMono = Geist_Mono({
++const geistMono = localFont({
++  src: '../../GeistMono-Regular.otf',
+   variable: "--font-geist-mono",
+-  subsets: ["latin"],
+ });
+ 
+ // Resolve a branding value for the requesting host: per-domain override first,
diff --git a/pkgs/by-name/bu/bulwark-webmail/package.nix b/pkgs/by-name/bu/bulwark-webmail/package.nix
new file mode 100644
index 000000000000..4e8c34dc1f4a
--- /dev/null
+++ b/pkgs/by-name/bu/bulwark-webmail/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  geist-font,
+  nodejs-slim,
+}:
+buildNpmPackage (finalAttrs: {
+  pname = "bulwark-webmail";
+  version = "1.8.1";
+
+  src = fetchFromGitHub {
+    owner = "bulwarkmail";
+    repo = "webmail";
+    tag = finalAttrs.version;
+    hash = "sha256-u4m3S33zH+1TUlexQk3HSM4lMhNbXRdax7LZPx9DCww=";
+  };
+
+  npmDepsHash = "sha256-q80VsVyGj/a5Fzf2DqNWMPXQdhFafiGJeJJ23gWduMU=";
+
+  patches = [ ./font-lookup.patch ];
+
+  postPatch = ''
+    cp ${geist-font}/share/fonts/opentype/Geist{,Mono}-Regular.otf .
+  '';
+
+  installPhase = ''
+    mkdir -p $out/share/bulwark-webmail $out/bin
+    cp -r .next/standalone/. $out/share/bulwark-webmail
+    cp -r .next/static $out/share/bulwark-webmail/.next/static
+    cp -r public $out/share/bulwark-webmail/public
+
+    makeWrapper "${lib.getExe nodejs-slim}" "$out/bin/bulwark-webmail" \
+      --add-flags "$out/share/bulwark-webmail/server.js" \
+  '';
+
+  __structuredAttrs = true;
+
+  meta = {
+    mainProgram = "bulwark-webmail";
+    description = "Self-hosted JMAP webmail for Stalwart Mail Server.";
+    homepage = "https://bulwarkmail.org/";
+    changelog = "https://github.com/bulwarkmail/webmail/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ ungeskriptet ];
+  };
+})
