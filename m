From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.datadog_trace: 1.19.2 -> 1.26.0
Date: Fri, 16 Oct 2026 09:25:39 +0000
Message-ID: <574777.patch.2f95afaef1e8@nixpkgs.nixlore.dev>
In-Reply-To: <574777@nixpkgs.nixlore.dev>
References: <574777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574777/commits/2f95afaef1e8296c7a3d764485a2bf325b869806
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../php-packages/datadog_trace/default.nix      | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/php-packages/datadog_trace/default.nix b/pkgs/development/php-packages/datadog_trace/default.nix
index 535f39c91450..e9fb4ffce15f 100644
--- a/pkgs/development/php-packages/datadog_trace/default.nix
+++ b/pkgs/development/php-packages/datadog_trace/default.nix
@@ -4,6 +4,7 @@
   stdenv,
   buildPecl,
   cargo,
+  cmake,
   rustc,
   fetchFromGitHub,
   rustPlatform,
@@ -15,32 +16,30 @@
 
 buildPecl rec {
   pname = "ddtrace";
-  version = "1.19.2";
+  version = "1.26.0";
 
   src = fetchFromGitHub {
     owner = "DataDog";
     repo = "dd-trace-php";
     rev = version;
     fetchSubmodules = true;
-    hash = "sha256-pfhoj5a+kUVOuMnAHgL2s05Pcc6uhlTcp2t5aj1eJ0E=";
+    hash = "sha256-ZwBN2lXX640SKrPgVibnAUtrBZbG9uIV9mZSAEDcHwA=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit src;
-    hash = "sha256-Onkkea1xntfSKVr2aoCy1Z9wGIdv/L7HRh7LGxv738M=";
+    hash = "sha256-T5MHDc5aOK4l3HfhGqK7JW69IiPVIe86LYBC1Gu35OA=";
   };
 
   env.NIX_CFLAGS_COMPILE = "-O2";
 
-  # Fix double slashes in Makefile paths to prevent impure path errors during
-  # linking. The Makefile has /$(builddir)/components-rs/... but builddir is
-  # already absolute (/build/source), creating //build/source/... paths.
-  postConfigure = ''
-    substituteInPlace Makefile --replace-fail '/$(builddir)/components-rs' '$(builddir)/components-rs'
-  '';
+  configureFlags = [ "--enable-ddtrace-libddwaf-source" ];
+
+  dontUseCmakeConfigure = true;
 
   nativeBuildInputs = [
     cargo
+    cmake
     rustc
     rustPlatform.bindgenHook
     rustPlatform.cargoSetupHook
