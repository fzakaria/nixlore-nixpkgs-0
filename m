From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] faq: modernize, fix version
Date: Sat, 25 Jul 2026 23:59:29 +0000
Message-ID: <545796.patch.a1cfd01560eb@nixpkgs.nixlore.dev>
In-Reply-To: <545796@nixpkgs.nixlore.dev>
References: <545796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545796/commits/a1cfd01560ebf07bd45cba8dbec2ac3265274813
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Versions are supposed to start with a number

Link: https://github.com/NixOS/nixpkgs/issues/541820

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/fa/faq/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fa/faq/package.nix b/pkgs/by-name/fa/faq/package.nix
index a8d9e4ba05e1..f33c2604a587 100644
--- a/pkgs/by-name/fa/faq/package.nix
+++ b/pkgs/by-name/fa/faq/package.nix
@@ -9,13 +9,15 @@
 buildGoModule (finalAttrs: {
   pname = "faq";
   # Latest git release (0.0.7) presents vendor issues - using latest commit instead.
-  version = "unstable-2022-01-09";
+  version = "0.0.7-unstable-2022-01-09";
+
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "jzelinskie";
     repo = "faq";
     rev = "594bb8e15dc4070300f39c168354784988646231";
-    sha256 = "1lqrchj4sj16n6y5ljsp8v4xmm57gzkavbddq23dhlgkg2lfyn91";
+    hash = "sha256-IVnvqHjzUdiGwK2treZ/p9TayUZXS1q8sSZITSRkGdM=";
   };
   vendorHash = "sha256-731eINkboZiuPXX/HQ4r/8ogLedKBWx1IV7BZRKwU3A";
 
@@ -26,7 +28,6 @@ buildGoModule (finalAttrs: {
 
   ldflags = [
     "-s"
-    "-w"
     "-X github.com/jzelinskie/faq/internal/version.Version=${finalAttrs.version}"
   ];
 
