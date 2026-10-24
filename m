From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anyzls: init
Date: Sat, 24 Oct 2026 14:42:07 +0000
Message-ID: <578341.patch.45361ae81ae3@nixpkgs.nixlore.dev>
In-Reply-To: <578341@nixpkgs.nixlore.dev>
References: <578341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578341/commits/45361ae81ae32df62d461bae0a41618282a87789
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anyzig/package.nix | 18 ++++++++++++++----
 pkgs/by-name/an/anyzls/package.nix |  1 +
 2 files changed, 15 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/an/anyzls/package.nix

diff --git a/pkgs/by-name/an/anyzig/package.nix b/pkgs/by-name/an/anyzig/package.nix
index 27a400e048b1..9c0e245cf429 100644
--- a/pkgs/by-name/an/anyzig/package.nix
+++ b/pkgs/by-name/an/anyzig/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   zig_0_17,
   nix-update-script,
+  anyzigExe ? "zig", # "zig" or "zls"
 }:
 
 let
@@ -11,7 +12,7 @@ let
 in
 
 stdenv.mkDerivation (finalAttrs: {
-  pname = "anyzig";
+  pname = "any${anyzigExe}";
   version = "2026_11_03";
 
   __structuredAttrs = true;
@@ -27,7 +28,8 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ zig ];
 
   zigDeps = zig.fetchDeps {
-    inherit (finalAttrs) pname version src;
+    inherit (finalAttrs) version src;
+    pname = "anyzig";
     hash = "sha256-UHKvzdYb7akR87WucYdCa/hlfo+KQxV8BSug7BbIkHk=";
   };
 
@@ -35,14 +37,22 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s ${finalAttrs.zigDeps} "$ZIG_GLOBAL_CACHE_DIR/p"
   '';
 
+  zigBuildFlags = lib.optionals (anyzigExe != "zig") [ "install-${anyzigExe}" ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dt $out/bin zig-out/bin/${anyzigExe}
+    runHook postInstall
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    description = "Universal zig executable that lets you run any version of zig";
+    description = "Universal ${anyzigExe} executable that lets you run any version of ${anyzigExe}";
     homepage = "https://github.com/marler8997/anyzig";
     changelog = "https://github.com/marler8997/anyzig/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ defelo ];
-    mainProgram = "zig";
+    mainProgram = anyzigExe;
   };
 })
diff --git a/pkgs/by-name/an/anyzls/package.nix b/pkgs/by-name/an/anyzls/package.nix
new file mode 100644
index 000000000000..43e11f5ed998
--- /dev/null
+++ b/pkgs/by-name/an/anyzls/package.nix
@@ -0,0 +1 @@
+{ anyzig }: anyzig.override { anyzigExe = "zls"; }
