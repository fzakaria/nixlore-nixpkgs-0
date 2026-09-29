From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] steampipePackages.steampipe-plugin-aws: modernize
Date: Tue, 29 Sep 2026 13:52:09 +0000
Message-ID: <568269.patch.d17631571b51@nixpkgs.nixlore.dev>
In-Reply-To: <568269@nixpkgs.nixlore.dev>
References: <568269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568269/commits/d17631571b5152586816ead34bc41d6089f5a6cf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../steampipe-plugin-aws/default.nix                 | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/misc/steampipe-packages/steampipe-plugin-aws/default.nix b/pkgs/tools/misc/steampipe-packages/steampipe-plugin-aws/default.nix
index 700c259bac2f..d8d2841b599b 100644
--- a/pkgs/tools/misc/steampipe-packages/steampipe-plugin-aws/default.nix
+++ b/pkgs/tools/misc/steampipe-packages/steampipe-plugin-aws/default.nix
@@ -6,14 +6,16 @@
   steampipe,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "steampipe-plugin-aws";
   version = "1.34.1";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "turbot";
     repo = "steampipe-plugin-aws";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-VM82348h5EYzV6cZwjm+MG9sd2uPjKOsurlrhC7oxxs=";
   };
 
@@ -24,8 +26,6 @@ buildGoModule rec {
     "-w"
   ];
 
-  doCheck = true;
-
   checkFlags =
     let
       # Requires network access
@@ -53,7 +53,7 @@ buildGoModule rec {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    changelog = "https://github.com/turbot/steampipe-plugin-aws/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/turbot/steampipe-plugin-aws/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     description = "AWS Plugin for Steampipe";
     homepage = "https://github.com/turbot/steampipe-plugin-aws";
     license = lib.licenses.asl20;
@@ -61,4 +61,4 @@ buildGoModule rec {
     maintainers = with lib.maintainers; [ anthonyroussel ];
     platforms = steampipe.meta.platforms;
   };
-}
+})
