From: "Joshua Ferguson" <joshua.ferguson.273@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] taws: init at 1.2.1
Date: Sun, 05 Apr 2026 00:43:33 +0000
Message-ID: <506812.patch.a2f2882e770b@nixpkgs.nixlore.dev>
In-Reply-To: <506812@nixpkgs.nixlore.dev>
References: <506812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506812/commits/a2f2882e770b2e2aa83c818a84dc166e8921cb44
X-GitHub-Login: skewballfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taws/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/taws/package.nix b/pkgs/by-name/ta/taws/package.nix
index 48a636aa2178..de6fae3d2cf3 100644
--- a/pkgs/by-name/ta/taws/package.nix
+++ b/pkgs/by-name/ta/taws/package.nix
@@ -25,7 +25,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-62Pk1RRx0eErGWNCYEyw0jFoNp97a+1kn5brgd81P5k=";
 
-  nativeBuildInputs = [ pkg-config makeWrapper ];
+  nativeBuildInputs = [
+    pkg-config
+    makeWrapper
+  ];
 
   buildInputs = [ openssl ];
 
@@ -34,7 +37,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --prefix PATH : ${lib.makeBinPath [ ssm-session-manager-plugin ]}
   '';
 
-
   passthru = {
     tests.version = testers.testVersion {
       package = taws;
