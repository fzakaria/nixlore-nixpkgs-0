From: "IanHollow" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] signal-desktop: ad-hoc sign the final Darwin bundle
Date: Sat, 28 Nov 2026 07:52:35 +0000
Message-ID: <594486.patch.63c2d720ffef@nixpkgs.nixlore.dev>
In-Reply-To: <594486@nixpkgs.nixlore.dev>
References: <594486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594486/commits/63c2d720ffefd397a530551f2a23daff5f805c13
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The linker signs the main executable, but the installed Signal.app has
no bundle resource seal and fails strict macOS verification.

Run the bundle signer after stripping and symlink normalization. Keep
the app and helper entitlements and allow Electron library loading
under the Hardened Runtime with ad-hoc signatures.

Check the installed bundle recursively with Apple's Security framework
on Darwin.

Assisted-by: Codex (gpt-6.2-sol)
---
 pkgs/by-name/si/signal-desktop/package.nix    | 25 ++++++++++-
 .../si/signal-desktop/sign-darwin-app.sh      | 45 +++++++++++++++++++
 .../si/signal-desktop/verify-darwin-app.c     | 38 ++++++++++++++++
 3 files changed, 107 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/si/signal-desktop/sign-darwin-app.sh
 create mode 100644 pkgs/by-name/si/signal-desktop/verify-darwin-app.c

diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
index 6e1236245097..2d055bddad0f 100644
--- a/pkgs/by-name/si/signal-desktop/package.nix
+++ b/pkgs/by-name/si/signal-desktop/package.nix
@@ -19,6 +19,9 @@
   makeDesktopItem,
   copyDesktopItems,
   xcodebuild,
+  rcodesign,
+  makeSetupHook,
+  runCommandCC,
   replaceVars,
   noto-fonts-color-emoji,
   nixosTests,
@@ -32,6 +35,14 @@ assert lib.throwIf (commandLineArgs != "")
   "`commandLineArgs` has been removed. Consider creating a wrapper script or a desktop entry with your desired flags."
   true;
 let
+  signDarwinAppHook = makeSetupHook {
+    name = "signal-desktop-darwin-signing-hook";
+    propagatedBuildInputs = [
+      python3
+      rcodesign
+    ];
+  } ./sign-darwin-app.sh;
+
   nodejs = nodejs_24;
   pnpm = pnpm_11;
   electron = electron_45;
@@ -123,6 +134,7 @@ stdenv.mkDerivation (finalAttrs: {
     jq
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    signDarwinAppHook
     xcodebuild
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
@@ -351,7 +363,18 @@ stdenv.mkDerivation (finalAttrs: {
       sticker-creator
       signal-sqlcipher
       ;
-    tests.application-launch = nixosTests.signal-desktop;
+    tests =
+      lib.optionalAttrs stdenv.hostPlatform.isLinux {
+        application-launch = nixosTests.signal-desktop;
+      }
+      // lib.optionalAttrs (stdenv.hostPlatform.isDarwin && stdenv.buildPlatform.isDarwin) {
+        darwin-bundle-signature = runCommandCC "signal-desktop-darwin-bundle-signature" { } ''
+          $CC -Wall -Wextra -Werror -framework CoreFoundation -framework Security \
+            ${./verify-darwin-app.c} -o verify-darwin-app
+          ./verify-darwin-app "${finalAttrs.finalPackage}/Applications/Signal.app"
+          touch "$out"
+        '';
+      };
     updateScript.command = [ ./update.sh ];
   };
 
diff --git a/pkgs/by-name/si/signal-desktop/sign-darwin-app.sh b/pkgs/by-name/si/signal-desktop/sign-darwin-app.sh
new file mode 100644
index 000000000000..2874dc3cca39
--- /dev/null
+++ b/pkgs/by-name/si/signal-desktop/sign-darwin-app.sh
@@ -0,0 +1,45 @@
+# shellcheck shell=bash
+
+signSignalDarwinApp() {
+  # Hardened runtime library validation rejects the Electron framework when
+  # the app or helpers lack a matching signing team ID. Keep Signal's other
+  # entitlements and allow library loading in both ad-hoc signing scopes.
+  python3 - <<'PY'
+import plistlib
+from pathlib import Path
+
+for name in ("entitlements.mac.plist", "entitlements.mac.inherit.plist"):
+    source = Path("build", name).read_bytes()
+    # Upstream puts license comments before the XML declaration.
+    entitlements = plistlib.loads(source[source.index(b"<?xml"):])
+    entitlements["com.apple.security.cs.disable-library-validation"] = True
+    Path(name).write_bytes(plistlib.dumps(entitlements))
+PY
+
+  local bundle="${out:?}/Applications/Signal.app"
+  local helper scope
+  local -a helperArgs=()
+  for helper in "${bundle}/Contents/Frameworks/Signal Helper"*.app; do
+    [[ -d "${helper}" ]] || continue
+    scope="${helper#"${bundle}/"}"
+    helperArgs+=(
+      --code-signature-flags "${scope}:runtime"
+      --entitlements-xml-file "${scope}:entitlements.mac.inherit.plist"
+    )
+  done
+  if ((${#helperArgs[@]} == 0)); then
+    echo "No Signal helper bundles found in ${bundle}" >&2
+    return 1
+  fi
+
+  rcodesign sign --config-file /dev/null --code-signature-flags runtime \
+    --entitlements-xml-file entitlements.mac.plist "${helperArgs[@]}" "${bundle}"
+}
+
+appendSignalDarwinSigningHook() {
+  # Strip runs during fixup. Append after setup hooks have registered their
+  # post-fixup actions so symlink normalization also runs before sealing.
+  postFixupHooks+=(signSignalDarwinApp)
+}
+
+preFixupHooks+=(appendSignalDarwinSigningHook)
diff --git a/pkgs/by-name/si/signal-desktop/verify-darwin-app.c b/pkgs/by-name/si/signal-desktop/verify-darwin-app.c
new file mode 100644
index 000000000000..1ce7261e4240
--- /dev/null
+++ b/pkgs/by-name/si/signal-desktop/verify-darwin-app.c
@@ -0,0 +1,38 @@
+#include <CoreFoundation/CoreFoundation.h>
+#include <Security/Security.h>
+#include <stdio.h>
+#include <string.h>
+
+int main(int argc, char **argv) {
+    if (argc != 2) {
+        fprintf(stderr, "usage: %s path/to/Signal.app\n", argv[0]);
+        return 1;
+    }
+
+    CFURLRef url = CFURLCreateFromFileSystemRepresentation(
+        kCFAllocatorDefault, (const UInt8 *)argv[1], strlen(argv[1]), true);
+    if (!url) {
+        fprintf(stderr, "Invalid bundle path: %s\n", argv[1]);
+        return 1;
+    }
+
+    SecStaticCodeRef code = NULL;
+    OSStatus status = SecStaticCodeCreateWithPath(url, kSecCSDefaultFlags, &code);
+    CFRelease(url);
+    if (status != errSecSuccess) {
+        fprintf(stderr, "Could not open bundle signature: %d\n", (int)status);
+        return 1;
+    }
+
+    // Use Apple's Security framework, which is available in the Nix sandbox.
+    CFErrorRef error = NULL;
+    status = SecStaticCodeCheckValidityWithErrors(
+        code, kSecCSCheckAllArchitectures | kSecCSCheckNestedCode | kSecCSStrictValidate,
+        NULL, &error);
+    CFRelease(code);
+    if (error) {
+        CFShow(error);
+        CFRelease(error);
+    }
+    return status == errSecSuccess ? 0 : 1;
+}
