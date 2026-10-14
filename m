From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 69/82] doc: add documentation on using Swift macros from the SDK
Date: Wed, 14 Oct 2026 12:58:15 +0000
Message-ID: <574002.patch.524c06c03ce1@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/524c06c03ce167fa7ed23b7e333d3fdf32c8d6a4
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/swift.section.md | 40 +++++++++++++++++++++++
 doc/redirects.json                        |  9 +++++
 2 files changed, 49 insertions(+)

diff --git a/doc/languages-frameworks/swift.section.md b/doc/languages-frameworks/swift.section.md
index d1e0d8496ee6..d0caef99fc56 100644
--- a/doc/languages-frameworks/swift.section.md
+++ b/doc/languages-frameworks/swift.section.md
@@ -246,6 +246,46 @@ To disable the SwiftPM install phase, include the following in your derivation:
 { dontUseSwiftpmInstall = true; }
 ```
 
+## Swift Macros {#ssec-swift-macros}
+
+Nixpkgs includes the stdlib macros (ObservationMacros and SwiftMacros) and FoundationMacros in the toolchain.
+Packages that need macros for Apple frameworks on Darwin have two options:
+- `open-apple-macros` provides open-source implementations of FoundationModelsMacros and SwiftUIMacros; or
+- `darwin.xcode-macros` provides macro libraries from Xcode not otherwise included in the toolchain, but they are unfree.
+
+Add the appropriate package to `depsBuildBuild` (because they are compiler plugins that run on the build platform).
+If you need to manually specify the path for a package because it or its build system invokes `swiftc` directly:
+
+### `open-apple-macros` {#ssec-swift-macros-open-apple-macros}
+```nix
+{
+  buildPhase = ''
+    runHook preBuild
+    swiftc \
+      -external-plugin-path ${open-apple-macros}/lib/swift/host/plugins#${open-apple-macros}/libexec/swift/plugins/OpenAppleMacrosServer \
+      -disable-sandbox \
+      *.swift \
+      -o the_binary
+    runHook postBuild
+  '';
+}
+```
+
+### `darwin.xcode-macros` {#ssec-swift-macros-xcode-macros}
+```nix
+{
+  # For `darwin.xcode-macros`
+  buildPhase = ''
+    runHook preBuild
+    swiftc \
+      -plugin-path ${darwin.xcode-macros}/lib/swift/host/plugins \
+      *.swift \
+      -o the_binary
+    runHook postBuild
+  '';
+}
+```
+
 ## Hooks {#ssec-swift-hooks}
 
 Swift provides the following hooks to automate builds and unpack dependencies:
diff --git a/doc/redirects.json b/doc/redirects.json
index 0bf223e00414..3ff8ce58c107 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -4642,6 +4642,15 @@
   "ssec-swiftpm-install-phase": [
     "index.html#ssec-swiftpm-install-phase"
   ],
+  "ssec-swift-macros": [
+    "index.html#ssec-swift-macros"
+  ],
+  "ssec-swift-macros-open-apple-macros": [
+    "index.html#ssec-swift-macros-open-apple-macros"
+  ],
+  "ssec-swift-macros-xcode-macros": [
+    "index.html#ssec-swift-macros-xcode-macros"
+  ],
   "ssec-swift-hooks": [
     "index.html#ssec-swift-hooks"
   ],
