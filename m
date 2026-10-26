From: "Miroslav Vadkerti" <mvadkert@redhat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] toolhive: 0.43.0 -> 0.56.0
Date: Mon, 26 Oct 2026 11:00:51 +0000
Message-ID: <579177.patch.1285955c9347@nixpkgs.nixlore.dev>
In-Reply-To: <579177@nixpkgs.nixlore.dev>
References: <579177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579177/commits/1285955c93473f73e9a84b3cb506f56fe67ee012
X-GitHub-Login: thrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream requires Go 1.27 since `v0.49.0`, so build with
`buildGo127Module`.

Changelog: https://github.com/stacklok/toolhive/releases/tag/v0.56.0

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Miroslav Vadkerti <mvadkert@redhat.com>
---
 pkgs/by-name/to/toolhive/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/to/toolhive/package.nix b/pkgs/by-name/to/toolhive/package.nix
index 29a512a506b0..c44b75f73151 100644
--- a/pkgs/by-name/to/toolhive/package.nix
+++ b/pkgs/by-name/to/toolhive/package.nix
@@ -1,23 +1,23 @@
 {
   lib,
-  buildGoModule,
+  buildGo127Module,
   fetchFromGitHub,
   nix-update-script,
   testers,
 }:
 
-buildGoModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "toolhive";
-  version = "0.43.0";
+  version = "0.56.0";
 
   src = fetchFromGitHub {
     owner = "stacklok";
     repo = "toolhive";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1l16z/Wz1VSZ1oE4Jh70pErKzaqysle48STHmpcfr5g=";
+    hash = "sha256-rssF9ODeL/ISfJSqzD40RhOz1AeX+gMs+ruf5XRT6iM=";
   };
 
-  vendorHash = "sha256-OU9Oyo54RIFGakO0sTcm+oPrg/80jXdz2DxFWhcYq88=";
+  vendorHash = "sha256-37Eq3KDt6pMFTLL2MgkD0F1WvEGUhtA8fTOuxPVcgyA=";
 
   ldflags = [
     "-s"
