From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spr: use libgit2 over vendored version
Date: Wed, 07 Oct 2026 00:32:20 +0000
Message-ID: <571113.patch.4804e8a1b57d@nixpkgs.nixlore.dev>
In-Reply-To: <571113@nixpkgs.nixlore.dev>
References: <571113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571113/commits/4804e8a1b57d116e40b5d0333f299433f4a974d0
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/sp/spr/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sp/spr/package.nix b/pkgs/by-name/sp/spr/package.nix
index fa5cb12f9d70..b3fc3c1178bd 100644
--- a/pkgs/by-name/sp/spr/package.nix
+++ b/pkgs/by-name/sp/spr/package.nix
@@ -1,6 +1,7 @@
 {
   fetchCrate,
   lib,
+  libgit2,
   openssl,
   pkg-config,
   rustPlatform,
@@ -17,9 +18,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-cQsxRrs/pBe/xmqpp5vi1VRJo8jCAufYJrMigxs/tWY=";
 
+  env.LIBGIT2_NO_VENDOR = 1;
+
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [ openssl ];
+  buildInputs = [
+    libgit2
+    openssl
+  ];
 
   meta = {
     description = "Submit pull requests for individual, amendable, rebaseable commits to GitHub";
