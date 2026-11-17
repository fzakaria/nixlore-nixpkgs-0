From: "LordMZTE" <lord@mzte.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] twitch-tui: 2.6.19 -> 3.0.0, use __structuredAttrs and strictDeps
Date: Tue, 17 Nov 2026 21:27:40 +0000
Message-ID: <589643.patch.ce264c67fb2f@nixpkgs.nixlore.dev>
In-Reply-To: <589643@nixpkgs.nixlore.dev>
References: <589643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589643/commits/ce264c67fb2f3f059bdac39265a235e0e2711f9b
X-GitHub-Login: LordMZTE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tw/twitch-tui/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tw/twitch-tui/package.nix b/pkgs/by-name/tw/twitch-tui/package.nix
index 6076bb742e71..7d8ddbf66896 100644
--- a/pkgs/by-name/tw/twitch-tui/package.nix
+++ b/pkgs/by-name/tw/twitch-tui/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "twitch-tui";
-  version = "2.6.19";
+  version = "3.0.0";
 
   src = fetchFromGitHub {
     owner = "Xithrius";
     repo = "twitch-tui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hA66YcxbQem9ymOu3tGA4biKUCoJ2jKnUSK+9+0P2Eg=";
+    hash = "sha256-xPCv+69e9JIPl7K59r8PfGeuqqJcwO4ZXXHNuWMc/FA=";
   };
 
-  cargoHash = "sha256-DMUE3sTJEz2AxUctnjm0CkvOqMeAw5urLPZkkHvf9A8=";
+  cargoHash = "sha256-kUAv0+BpC3l2Z8Tos/X7bysrjoqXODBPdJ9fz6Wocx4=";
 
   nativeBuildInputs = [
     pkg-config
@@ -28,6 +28,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     openssl
   ];
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
