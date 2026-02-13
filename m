From: "Ivan Malison" <IvanMalison@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] playwright-cli: init at 0.1.1
Date: Fri, 13 Feb 2026 21:33:06 +0000
Message-ID: <490230.patch.391fc2d71a73@nixpkgs.nixlore.dev>
In-Reply-To: <490230@nixpkgs.nixlore.dev>
References: <490230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490230/commits/391fc2d71a73fe8a51edf20b7285b56781374816
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/playwright-cli/package.nix | 60 ++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/pl/playwright-cli/package.nix

diff --git a/pkgs/by-name/pl/playwright-cli/package.nix b/pkgs/by-name/pl/playwright-cli/package.nix
new file mode 100644
index 000000000000..e93aba7abd15
--- /dev/null
+++ b/pkgs/by-name/pl/playwright-cli/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  makeBinaryWrapper,
+  playwright-driver,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "playwright-cli";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "microsoft";
+    repo = "playwright-cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Ao3phIPinliFDK04u/V3ouuOfwMDVf/qBUpQPESziFQ=";
+  };
+
+  npmDepsHash = "sha256-4x3ozVrST6LtLoHl9KtmaOKrkYwCK84fwEREaoNaESc=";
+
+  dontNpmBuild = true;
+
+  # playwright-cli imports playwright/lib/cli/client/program, which current
+  # nixpkgs playwright-test does not export, so keep the vendored Playwright
+  # until nixpkgs Playwright is updated to a compatible version.
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  postFixup = ''
+    wrapProgram $out/bin/playwright-cli \
+      --set-default PLAYWRIGHT_BROWSERS_PATH ${playwright-driver.browsers}
+  '';
+
+  doInstallCheck = true;
+  # versionCheckHook is not usable here: `playwright-cli --version` reports the
+  # bundled Playwright version (e.g. "1.59.0-alpha-1771104257000"), not this
+  # package's version, so it can never match finalAttrs.version. Assert instead
+  # that the wrapped CLI actually starts and reports a plausible version.
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    versionOutput=$($out/bin/playwright-cli --version)
+    echo "playwright-cli --version: $versionOutput"
+    if ! grep -Eq '^[0-9]+\.[0-9]+\.[0-9]+' <<<"$versionOutput"; then
+      echo "unexpected 'playwright-cli --version' output" >&2
+      exit 1
+    fi
+
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    description = "Playwright CLI for browser automation";
+    homepage = "https://github.com/microsoft/playwright-cli";
+    changelog = "https://github.com/microsoft/playwright-cli/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ imalison ];
+    mainProgram = "playwright-cli";
+  };
+})
