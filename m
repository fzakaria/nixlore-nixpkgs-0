From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] squix: fix build with system libs
Date: Wed, 25 Nov 2026 05:03:19 +0000
Message-ID: <592823.patch.e57d1fef0169@nixpkgs.nixlore.dev>
In-Reply-To: <592823@nixpkgs.nixlore.dev>
References: <592823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592823/commits/e57d1fef0169df64eaec4fa7a331cbf0607443c6
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/sq/squix/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/sq/squix/package.nix b/pkgs/by-name/sq/squix/package.nix
index 98ef9fe8c859..24aff77af16b 100644
--- a/pkgs/by-name/sq/squix/package.nix
+++ b/pkgs/by-name/sq/squix/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildGoModule,
+  duckdb,
   fetchFromGitHub,
   writableTmpDirAsHomeHook,
   versionCheckHook,
@@ -21,6 +22,8 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-kSv3VAQi+qdT29gZAjLmHauItaMFd9NG7bdRtQE1MZo=";
 
+  buildInputs = [ duckdb ];
+
   ldflags = [
     "-s"
     "-w"
