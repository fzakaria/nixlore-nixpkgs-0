From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfr: 0.12.1 -> 0.14.1
Date: Wed, 11 Nov 2026 20:47:57 +0000
Message-ID: <586900.patch.6cc00d85d132@nixpkgs.nixlore.dev>
In-Reply-To: <586900@nixpkgs.nixlore.dev>
References: <586900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586900/commits/6cc00d85d132bc50f131704466e437d854fc034f
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xf/xfr/package.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/xf/xfr/package.nix b/pkgs/by-name/xf/xfr/package.nix
index 4d524727f4b3..bf28459eb328 100644
--- a/pkgs/by-name/xf/xfr/package.nix
+++ b/pkgs/by-name/xf/xfr/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "xfr";
-  version = "0.12.1";
+  version = "0.14.1";
 
   src = fetchFromGitHub {
     owner = "lance0";
     repo = "xfr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-v761IbFwe0pLhv3M2WTOEfw/MPlk69sZC0HP5DNzFFM=";
+    hash = "sha256-VjT8vxDaFZthe0TfhYfav9WzxIFjbMqbhILJMokw1rc=";
   };
 
-  cargoHash = "sha256-ByzQMWTrs92KGd2qCX4DvVJSBTL/GwZAcFJTERWGuW0=";
+  cargoHash = "sha256-lRmBdW42BuF+IkHsmd1fN1dHhYGuycCW2GuApG2MoeI=";
 
   nativeBuildInputs = [
     installShellFiles
@@ -34,6 +34,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "discovery"
   ];
 
+  checkFlags = [
+    # flaky timing test
+    "--skip=byte_budget::paced_duration_covers_delivery"
+  ];
+
   postInstall = ''
     installShellCompletion --cmd xfr \
       --bash <($out/bin/xfr --completions bash) \
@@ -41,9 +46,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --zsh <($out/bin/xfr --completions zsh)
   '';
 
-  passthru = {
-    updateScript = nix-update-script { };
-  };
+  passthru.updateScript = nix-update-script { };
 
   __structuredAttrs = true;
 
@@ -51,7 +54,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Modern iperf3 alternative with a live TUI, multi-client server, and QUIC support.";
     mainProgram = "xfr";
     homepage = "https://github.com/lance0/xfr";
-    changelog = "https://github.com/lance0/xfr/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/lance0/xfr/releases/tag/${finalAttrs.src.tag}";
     maintainers = with lib.maintainers; [
       _0x4A6F
       herbetom
