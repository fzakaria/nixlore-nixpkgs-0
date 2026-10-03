From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/cosmic: reword intro and first example
Date: Sat, 03 Oct 2026 15:02:40 +0000
Message-ID: <569864.patch.f2002d1533e9@nixpkgs.nixlore.dev>
In-Reply-To: <569864@nixpkgs.nixlore.dev>
References: <569864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569864/commits/f2002d1533e99cd51bad438c84536ebff014f09c
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/cosmic.section.md | 40 ++++++++++++----------
 1 file changed, 22 insertions(+), 18 deletions(-)

diff --git a/doc/languages-frameworks/cosmic.section.md b/doc/languages-frameworks/cosmic.section.md
index 3538275a7f77..9d3192757248 100644
--- a/doc/languages-frameworks/cosmic.section.md
+++ b/doc/languages-frameworks/cosmic.section.md
@@ -1,37 +1,41 @@
 # COSMIC {#sec-language-cosmic}
 
-## Packaging COSMIC applications {#ssec-cosmic-packaging}
-
 COSMIC (Computer Operating System Main Interface Components) is a desktop environment developed by
 System76, primarily for the Pop!_OS Linux distribution. Applications in the COSMIC ecosystem are
-written in Rust and use libcosmic, which builds on the Iced GUI framework. This section explains
-how to package and integrate COSMIC applications within Nix.
+written in Rust and use libcosmic, which builds on the Iced GUI framework.
 
-### libcosmicAppHook {#ssec-cosmic-libcosmic-app-hook}
-
-The `libcosmicAppHook` is a setup hook that helps with this by automatically configuring
-and wrapping applications based on libcosmic. It handles many common requirements like:
+## Packaging COSMIC applications {#ssec-cosmic-packaging}
 
-- Setting up proper linking for libraries that may be dlopen'd by libcosmic/iced apps
-- Configuring XDG paths for settings schemas, icons, and other resources
-- Managing Vergen environment variables for build-time information
-- Setting up Rust linker flags for specific libraries
+### Add the hook to a package {#ssec-cosmic-libcosmic-app-hook}
 
-Add the hook to your package's `nativeBuildInputs`:
+Add the hook to `nativeBuildInputs`:
 
 ```nix
 {
-  lib,
   rustPlatform,
+  fetchFromGitHub,
   libcosmicAppHook,
 }:
-rustPlatform.buildRustPackage {
-  # ...
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "cosmic-ext-calculator";
+  version = "0.2.1";
+
+  src = fetchFromGitHub {
+    owner = "cosmic-utils";
+    repo = "calculator";
+    tag = finalAttrs.version;
+    hash = "sha256-t8xuM0B2eh2AbAhDgSOGapTwmmm9eC+wHsqwq4Jn5yU=";
+  };
+
+  cargoHash = "sha256-a4WckNyKXS71dT0uYbO7tUUmD0Dw8vSzrPp29O4aiAk=";
+
   nativeBuildInputs = [ libcosmicAppHook ];
-  # ...
-}
+})
 ```
 
+The hook wraps every executable in the output, sets the search paths
+libcosmic reads at runtime, and links the libraries that libcosmic and Iced load with `dlopen`.
+
 ### Settings fallback {#ssec-cosmic-settings-fallback}
 
 COSMIC applications use libcosmic's UI components, which may need access to theme settings. The
