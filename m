From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] vellum: 0.7.0 -> 1.0.0
Date: Sat, 22 Aug 2026 15:31:03 +0000
Message-ID: <555427.patch.ce1dcba05ce4@nixpkgs.nixlore.dev>
In-Reply-To: <555427@nixpkgs.nixlore.dev>
References: <555427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555427/commits/ce1dcba05ce472da689a169eb1cfe905fa6cf598
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vellum/package.nix | 33 +++++++++++++++++-------------
 1 file changed, 19 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/ve/vellum/package.nix b/pkgs/by-name/ve/vellum/package.nix
index b637f8040edd..16a59cdad1b2 100644
--- a/pkgs/by-name/ve/vellum/package.nix
+++ b/pkgs/by-name/ve/vellum/package.nix
@@ -1,9 +1,9 @@
 {
   fetchFromGitHub,
+  fontconfig,
   installShellFiles,
   lib,
   libxkbcommon,
-  makeBinaryWrapper,
   pkg-config,
   rustPlatform,
   versionCheckHook,
@@ -13,41 +13,46 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "vellum";
-  version = "0.7.0";
+  version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "greyxp1";
     repo = "vellum";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tIPQ0uFnklgb39i0bS0Rz1jXJlVF6dz5jxMMxSyH+aA=";
+    hash = "sha256-S+0z8epsGS9nFVH3vzoZ50fjdnxo4Mb2zgBJ6ryNgdU=";
   };
 
-  cargoHash = "sha256-uycCEO07mrucAxbgsePcUjy0qyRSDJQqGftHZ6ujWMg=";
+  cargoHash = "sha256-7v4bFe4Kuxph1BxG7tZxps/K6QzreZRLmwWATtgUmx0=";
 
   __structuredAttrs = true;
 
   nativeBuildInputs = [
     installShellFiles
-    makeBinaryWrapper
     pkg-config
   ];
 
   buildInputs = [
+    fontconfig
     libxkbcommon
     wayland
   ];
 
   postInstall = ''
-    manDir=$(find target -type d -path '*/build/vellum-*/out/man' -print -quit)
-    installManPage "$manDir"/*.1
+    outputDir=$(find target -type d -path '*/build/vellum-*/out' -print -quit | head -n 1)
 
-    wrapProgram $out/bin/vellum \
-      --prefix LD_LIBRARY_PATH : ${
-        lib.makeLibraryPath [
-          vulkan-loader
-          wayland
-        ]
-      }
+    installManPage "$outputDir"/man/*.1
+    installShellCompletion "$outputDir"/completions/vellum.{bash,fish,nu} \
+      --zsh "$outputDir"/completions/_vellum
+
+    install -Dm644 "$outputDir"/completions/vellum.elv \
+      $out/share/elvish/lib/vellum.elv
+    install -Dm644 "$outputDir"/completions/_vellum.ps1 \
+      $out/share/powershell/vellum.Completion.ps1
+  '';
+
+  postFixup = ''
+    # wgpu loads Vulkan dynamically, so its path must be added after RPATH shrinking.
+    patchelf --add-rpath "${lib.makeLibraryPath [ vulkan-loader ]}" "$out/bin/vellum"
   '';
 
   doInstallCheck = true;
