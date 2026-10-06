From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] starship-jj: use libgit2 over vendored version
Date: Tue, 06 Oct 2026 23:26:15 +0000
Message-ID: <571101.patch.f3b08da6fd2b@nixpkgs.nixlore.dev>
In-Reply-To: <571101@nixpkgs.nixlore.dev>
References: <571101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571101/commits/f3b08da6fd2b06daf7fd203c7b860cf2b475b316
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/st/starship-jj/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/st/starship-jj/package.nix b/pkgs/by-name/st/starship-jj/package.nix
index 188935d6e00c..53671e8814df 100644
--- a/pkgs/by-name/st/starship-jj/package.nix
+++ b/pkgs/by-name/st/starship-jj/package.nix
@@ -2,6 +2,8 @@
   lib,
   fetchCrate,
   rustPlatform,
+  pkg-config,
+  libgit2,
   nix-update-script,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -13,7 +15,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-oisz3V3UDHvmvbA7+t5j7waN9NykMUWGOpEB5EkmYew=";
   };
 
+  env.LIBGIT2_NO_VENDOR = 1;
+
   cargoHash = "sha256-NNeovW27YSK/fO2DjAsJqBvebd43usCw7ni47cgTth8=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ libgit2 ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
