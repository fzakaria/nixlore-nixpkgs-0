From: "Patrick Shaw" <mail@patrickshaw.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] playwright-chromium: init at 153.0.8010.12
Date: Sat, 10 Oct 2026 18:26:38 +0000
Message-ID: <572572.patch.909c5e22f0a3@nixpkgs.nixlore.dev>
In-Reply-To: <572572@nixpkgs.nixlore.dev>
References: <572572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572572/commits/909c5e22f0a388f0c050b3e8508c89589f068907
X-GitHub-Login: PatrickShaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Exposes the Chrome for Testing build playwright-driver already ships as a
standalone executable. chromium is Linux-only, so this gives Darwin users a
nixpkgs Chromium for tools like chrome-devtools-mcp and Puppeteer without
adding new sources to maintain.
---
 .../pl/playwright-chromium/package.nix        | 57 +++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/pl/playwright-chromium/package.nix

diff --git a/pkgs/by-name/pl/playwright-chromium/package.nix b/pkgs/by-name/pl/playwright-chromium/package.nix
new file mode 100644
index 000000000000..20c3e6888fad
--- /dev/null
+++ b/pkgs/by-name/pl/playwright-chromium/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenvNoCC,
+  makeWrapper,
+  playwright-driver,
+  testers,
+}:
+let
+  chromium = playwright-driver.components.chromium;
+
+  executablePaths = {
+    x86_64-linux = "chrome-linux64/chrome";
+    aarch64-linux = "chrome-linux-arm64/chrome";
+    aarch64-darwin = "chrome-mac-arm64/Google Chrome for Testing.app/Contents/MacOS/Google Chrome for Testing";
+  };
+  executablePath =
+    executablePaths.${stdenvNoCC.hostPlatform.system}
+      or (throw "playwright-chromium: unsupported system ${stdenvNoCC.hostPlatform.system}");
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "playwright-chromium";
+  version = playwright-driver.browsersJSON.chromium.browserVersion;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  dontUnpack = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+
+    makeWrapper "${chromium}/${executablePath}" "$out/bin/playwright-chromium"
+
+    runHook postInstall
+  '';
+
+  passthru.tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
+
+  meta = {
+    description = "Chrome for Testing build pinned and patched for Playwright";
+    longDescription = ''
+      Exposes the Chromium from playwright-driver as a standalone binary.
+      Useful for tools that drive Chrome over the DevTools protocol
+      (e.g. chrome-devtools-mcp, Puppeteer) on platforms where the chromium
+      package isn't available, such as Darwin. Note that its version follows Playwright
+      rather than Chrome's stable channel.
+    '';
+    homepage = "https://developer.chrome.com/blog/chrome-for-testing";
+    license = lib.licenses.bsd3;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    inherit (playwright-driver.meta) maintainers;
+    platforms = lib.attrNames executablePaths;
+    mainProgram = "playwright-chromium";
+  };
+})
