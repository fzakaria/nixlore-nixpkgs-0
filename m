From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-apple-macros: include the Previews macros
Date: Thu, 22 Oct 2026 03:26:19 +0000
Message-ID: <577170.patch.5b6909716079@nixpkgs.nixlore.dev>
In-Reply-To: <577170@nixpkgs.nixlore.dev>
References: <577170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577170/commits/5b69097160790ec9e9d398367f7d2dfc58b895ff
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/swift.section.md     | 2 +-
 pkgs/by-name/op/open-apple-macros/package.nix | 1 +
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/swift.section.md b/doc/languages-frameworks/swift.section.md
index d0caef99fc56..75bf28e80432 100644
--- a/doc/languages-frameworks/swift.section.md
+++ b/doc/languages-frameworks/swift.section.md
@@ -250,7 +250,7 @@ To disable the SwiftPM install phase, include the following in your derivation:
 
 Nixpkgs includes the stdlib macros (ObservationMacros and SwiftMacros) and FoundationMacros in the toolchain.
 Packages that need macros for Apple frameworks on Darwin have two options:
-- `open-apple-macros` provides open-source implementations of FoundationModelsMacros and SwiftUIMacros; or
+- `open-apple-macros` provides open-source implementations of FoundationModelsMacros, Previews, and SwiftUIMacros; or
 - `darwin.xcode-macros` provides macro libraries from Xcode not otherwise included in the toolchain, but they are unfree.
 
 Add the appropriate package to `depsBuildBuild` (because they are compiler plugins that run on the build platform).
diff --git a/pkgs/by-name/op/open-apple-macros/package.nix b/pkgs/by-name/op/open-apple-macros/package.nix
index 24927ea1c11e..75d304407696 100644
--- a/pkgs/by-name/op/open-apple-macros/package.nix
+++ b/pkgs/by-name/op/open-apple-macros/package.nix
@@ -35,6 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     ''
       declare -a supportedPlugins=(
         FoundationModels
+        Previews
         SwiftUI
       )
 
