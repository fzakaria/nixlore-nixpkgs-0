From: "Connor Slade" <connor@connorcode.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mslicer: Update tag format and package descriptio
Date: Sat, 10 Oct 2026 05:20:38 +0000
Message-ID: <572358.patch.2cdccce54fd6@nixpkgs.nixlore.dev>
In-Reply-To: <572358@nixpkgs.nixlore.dev>
References: <572358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572358/commits/2cdccce54fd646486578ecb00b5319f484bf09ba
X-GitHub-Login: connorslade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ms/mslicer/package.nix | 29 ++++++++++++++++-------------
 1 file changed, 16 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ms/mslicer/package.nix b/pkgs/by-name/ms/mslicer/package.nix
index f062635b7ee5..b2bb259a711b 100644
--- a/pkgs/by-name/ms/mslicer/package.nix
+++ b/pkgs/by-name/ms/mslicer/package.nix
@@ -15,20 +15,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mslicer";
-  version = "0.6.0";
+  version = "0.9.2";
 
   src = fetchFromGitHub {
     owner = "connorslade";
     repo = "mslicer";
-    rev = finalAttrs.version;
-    hash = "sha256-kDpV9UlqiqV+/h0PWk6fsOWumCHben4gkQk1mEXE5wk=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-qAWUSjfhz4iQ5JkFoxTPP3hQZ9q4i7Gtx4tmfgk5YvY=";
   };
 
-  cargoHash = "sha256-o1igInyC0N8TorQ/naKbRyTTdZiaSNquVy0i0jzNcAk=";
-
-  postPatch = ''
-    patchShebangs --build dist/msla_format/generate.sh
-  '';
+  cargoHash = "sha256-g1RDUqmVjqvzh32B7m8zA6JmP4bsHKqptGzNoH0QzT8=";
 
   buildInputs = [
     libglvnd
@@ -58,15 +54,22 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--pop-state"
   ];
 
-  # Build all binaries (e.g. the cli `slicer`) -- not just the default `mslicer` GUI application:
-  cargoBuildFlags = [ "--workspace" ];
+  cargoBuildFlags = [
+    "--package"
+    "mslicer"
+    "--package"
+    "slicer"
+  ];
+
+  strictDeps = true;
 
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    description = "Experimental open source slicer for masked stereolithography (resin) printers";
-    homepage = "https://connorcode.com/projects/mslicer";
-    changelog = "https://github.com/connorslade/mslicer/releases/tag/${finalAttrs.version}";
+    mainProgram = "mslicer";
+    description = "High-performance, open-source slicer for MSLA resin printers";
+    homepage = "https://mslicer.com";
+    changelog = "https://github.com/connorslade/mslicer/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ colinsane ];
     platforms = lib.platforms.linux;
