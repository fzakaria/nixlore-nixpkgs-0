From: "Patrick Shaw" <mail@patrickshaw.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] playwright-chromium: init at 156.0.8078.4
Date: Sat, 10 Oct 2026 18:26:39 +0000
Message-ID: <572572.patch.eca0cbc1fa37@nixpkgs.nixlore.dev>
In-Reply-To: <572572@nixpkgs.nixlore.dev>
References: <572572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572572/commits/eca0cbc1fa37bea264f82d3f89f54db521f7d584
X-GitHub-Login: PatrickShaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Exposes the Chrome for Testing build playwright-driver already ships as a
standalone executable. chromium is Linux-only, so this gives Darwin users a
nixpkgs Chromium for tools like chrome-devtools-mcp and Puppeteer without
adding new sources to maintain.
---
 .../pl/playwright-chromium/package.nix        | 59 +++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/pl/playwright-chromium/package.nix

diff --git a/pkgs/by-name/pl/playwright-chromium/package.nix b/pkgs/by-name/pl/playwright-chromium/package.nix
new file mode 100644
index 000000000000..de6e699ec8fa
--- /dev/null
+++ b/pkgs/by-name/pl/playwright-chromium/package.nix
@@ -0,0 +1,59 @@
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
+    # Chrome for Testing bundles Google's Widevine CDM, whose licence forbids
+    # redistribution, so the build as a whole can't be bsd3 like Chromium's source.
+    license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = [ lib.maintainers.patrickshaw ] ++ playwright-driver.meta.maintainers;
+    platforms = lib.attrNames executablePaths;
+    mainProgram = "playwright-chromium";
+  };
+})
