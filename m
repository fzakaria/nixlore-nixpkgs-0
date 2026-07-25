From: "tobinio" <tobias.frischmann@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cargo-features-manager: 0.11.0 -> 0.12.0
Date: Sat, 25 Jul 2026 12:14:44 +0000
Message-ID: <545586.patch.3e8c407bf3e0@nixpkgs.nixlore.dev>
In-Reply-To: <545586@nixpkgs.nixlore.dev>
References: <545586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545586/commits/3e8c407bf3e071f85a255c8b9324bb0601d72da2
X-GitHub-Login: ToBinio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ca/cargo-features-manager/package.nix     | 21 +++++++++----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-features-manager/package.nix b/pkgs/by-name/ca/cargo-features-manager/package.nix
index 6bda02a5182b..da1bea882b76 100644
--- a/pkgs/by-name/ca/cargo-features-manager/package.nix
+++ b/pkgs/by-name/ca/cargo-features-manager/package.nix
@@ -1,27 +1,26 @@
 {
   lib,
   rustPlatform,
-  fetchFromGitHub,
+  fetchFromTangled,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-features-manager";
-  version = "0.11.0";
+  version = "0.12.0";
 
-  src = fetchFromGitHub {
-    owner = "ToBinio";
-    repo = "cargo-features-manager";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-ay6nhRmGRBURisfr7qnnWCKn8JCnFh9x0TJ7vK2p4PU=";
+  src = fetchFromTangled {
+    did = "did:plc:ecwggpjedavt2waazmc4nuft";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-bfBSnC2qk19w6G81NdplPuiZvS1PRUNjCP8ozwuoTac=";
   };
 
-  cargoHash = "sha256-QB+0ezc7IQPzSym/Lfqjnh24tHKKwLqIpnGPNFQxI5M=";
+  cargoHash = "sha256-MwfeVPmS4KE1vJ9aEUXZpT+AbPaOP8Rs65vSFarKal0=";
 
   meta = {
     description = "TUI-like cli tool to manage the features of your rust-projects dependencies";
-    homepage = "https://github.com/ToBinio/cargo-features-manager";
-    changelog = "https://github.com/ToBinio/cargo-features-manager/blob/v${finalAttrs.version}/CHANGELOG.md";
+    homepage = "https://tangled.org/tobinio.dev/cargo-features-manager";
+    changelog = "https://tangled.org/tobinio.dev/cargo-features-manager/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ luftmensch-luftmensch ];
+    maintainers = with lib.maintainers; [ tobinio ];
     mainProgram = "cargo-features";
   };
 })
