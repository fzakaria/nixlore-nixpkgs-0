From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] usacloud: modernize slightly
Date: Sat, 15 Aug 2026 02:42:38 +0000
Message-ID: <552856.patch.fbabf422cb53@nixpkgs.nixlore.dev>
In-Reply-To: <552856@nixpkgs.nixlore.dev>
References: <552856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552856/commits/fbabf422cb53692678f32187953cdeaaed422dde
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/us/usacloud/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/us/usacloud/package.nix b/pkgs/by-name/us/usacloud/package.nix
index 37ab99361365..d837f439e008 100644
--- a/pkgs/by-name/us/usacloud/package.nix
+++ b/pkgs/by-name/us/usacloud/package.nix
@@ -11,6 +11,8 @@ buildGoModule (finalAttrs: {
   pname = "usacloud";
   version = "1.22.8";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "sacloud";
     repo = "usacloud";
@@ -22,7 +24,6 @@ buildGoModule (finalAttrs: {
 
   ldflags = [
     "-s"
-    "-w"
     "-X=github.com/sacloud/usacloud/pkg/version.Revision=${finalAttrs.src.rev}"
   ];
 
