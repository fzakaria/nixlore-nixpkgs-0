From: "Karolis Stasaitis" <contact@carlossless.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] packetry: 0.4.0 -> 0.5.0
Date: Thu, 09 Jul 2026 11:10:50 +0000
Message-ID: <539951.patch.618ccd102fff@nixpkgs.nixlore.dev>
In-Reply-To: <539951@nixpkgs.nixlore.dev>
References: <539951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539951/commits/618ccd102fff1e6900dcc431e4539cfaf1c30dad
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/packetry/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pa/packetry/package.nix b/pkgs/by-name/pa/packetry/package.nix
index 256dd0437f6e..a66f9d169798 100644
--- a/pkgs/by-name/pa/packetry/package.nix
+++ b/pkgs/by-name/pa/packetry/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "packetry";
-  version = "0.4.0";
+  version = "0.5.0";
 
   src = fetchFromGitHub {
     owner = "greatscottgadgets";
     repo = "packetry";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eDVom0kAL1QwO8BtrJS76VTvxtKs7CP6Ob5BWlE6wOM=";
+    hash = "sha256-mgQmorh/MSSufVyOspVtZhBn4nS1vITAiiDXv+/dc/o=";
   };
 
-  cargoHash = "sha256-he+Y2vBCw5lmYe5x6myIxMKRIohBCLDQ/B1EV+4pKGs=";
+  cargoHash = "sha256-qku45EAnsZetQ3Q0Y5Pr1OL/St0j6DGIjnlohA8+pDs=";
 
   nativeBuildInputs = [
     pkg-config
@@ -34,7 +34,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   # Disable test_replay tests as they need a gui
   preCheck = ''
-    sed -i 's:#\[test\]:#[test] #[ignore]:' src/test_replay.rs
+    substituteInPlace src/ui/test_replay.rs \
+      --replace-fail '#[test]' '#[test] #[ignore]'
   '';
 
   nativeInstallCheckInputs = [ versionCheckHook ];
