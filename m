From: "Otavio Salvador" <otavio@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] t3code: align browser setup and AppArmor with the store executable
Date: Mon, 02 Nov 2026 17:58:43 +0000
Message-ID: <582335.patch.48f857644044@nixpkgs.nixlore.dev>
In-Reply-To: <582335@nixpkgs.nixlore.dev>
References: <582335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582335/commits/48f85764404487e8c5c2372f2ac4f4f6d1d8b2ca
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Match the canonical packaged executable in the AppArmor profile. Key
its profile name and filename by the browser store path so an existing
cache-only profile, or one for an older store result, cannot make setup
skip registration. Keep those older profiles available to other T3
installations.

Use the same packaged executable for setup's library diagnostics rather
than scanning cached runtime downloads.

Validated profile migration with a restricted-host filesystem fixture,
profile parsing and kernel attachment in an AppArmor-enabled NixOS VM,
and setup with a stale cached browser. The full t3code build passes.

Assisted-by: Codex (gpt-6.1-sol)
---
 pkgs/by-name/t3/t3code/unwrapped.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/t3/t3code/unwrapped.nix b/pkgs/by-name/t3/t3code/unwrapped.nix
index 59e405556212..6ce133496419 100644
--- a/pkgs/by-name/t3/t3code/unwrapped.nix
+++ b/pkgs/by-name/t3/t3code/unwrapped.nix
@@ -35,6 +35,7 @@ stdenv.mkDerivation (
     nodejs = nodejs_26;
     pnpm = pnpm_12;
     browser = callPackage ./browser.nix { };
+    browserProfileName = "t3-nix-${builtins.baseNameOf (toString browser)}";
     withBrowser = lib.meta.availableOn stdenv.hostPlatform browser;
     desktopIcon =
       if stdenv.hostPlatform.isDarwin then
@@ -74,6 +75,17 @@ stdenv.mkDerivation (
       substituteInPlace apps/server/src/preview/PreviewBrowser.ts \
         --replace-fail 'const executable = path.join(installRoot, release.version, executableName);' \
                        'const executable = "${lib.getExe browser}";'
+
+      # Key the profile by store path so setup also runs after browser updates
+      # or when an upstream cache-only profile is already installed.
+      substituteInPlace apps/server/src/preview/PreviewBrowserHost.ts \
+        --replace-fail 't3-chrome-headless-shell' '${browserProfileName}' \
+        --replace-fail '/**/tools/chrome-headless-shell/*/*/chrome-headless-shell' \
+                       '${browser}/libexec/t3code-browser/chrome-headless-shell'
+
+      substituteInPlace apps/server/src/cli/browser.ts \
+        --replace-fail 'const browser = yield* installedBrowser(baseDirPath);' \
+                       'const browser = Option.some("${lib.getExe browser}");'
     '';
 
     nativeBuildInputs = [
