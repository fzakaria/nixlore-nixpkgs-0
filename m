From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] anyzig: set version via `-Dforce-version`
Date: Tue, 17 Nov 2026 15:27:47 +0000
Message-ID: <589557.patch.0b91f12c9b49@nixpkgs.nixlore.dev>
In-Reply-To: <589557@nixpkgs.nixlore.dev>
References: <589557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589557/commits/0b91f12c9b49dfa96eb970fd67c8756174c653a8
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anyzig/package.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/anyzig/package.nix b/pkgs/by-name/an/anyzig/package.nix
index cc2645af91c0..76636ad561a5 100644
--- a/pkgs/by-name/an/anyzig/package.nix
+++ b/pkgs/by-name/an/anyzig/package.nix
@@ -44,7 +44,10 @@ stdenv.mkDerivation (finalAttrs: {
     chmod -R +w "$ZIG_LIB_DIR"
   '';
 
-  zigBuildFlags = lib.optionals (anyzigExe != "zig") [ "install-${anyzigExe}" ];
+  zigBuildFlags = [
+    "-Dforce-version=v${finalAttrs.version}"
+  ]
+  ++ lib.optionals (anyzigExe != "zig") [ "install-${anyzigExe}" ];
 
   installPhase = ''
     runHook preInstall
@@ -52,6 +55,14 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  # versionCheckHook doesn't support multiple arguments
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+    $out/bin/${anyzigExe} any version | grep -F 'v${finalAttrs.version}'
+    runHook postInstallCheck
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
