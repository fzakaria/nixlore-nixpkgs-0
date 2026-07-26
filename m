From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pql: modernize
Date: Sun, 26 Jul 2026 21:50:34 +0000
Message-ID: <546085.patch.6d73b3816c89@nixpkgs.nixlore.dev>
In-Reply-To: <546085@nixpkgs.nixlore.dev>
References: <546085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546085/commits/6d73b3816c8981bdc1833901a7b9b47024a88fea
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/pq/pql/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pq/pql/package.nix b/pkgs/by-name/pq/pql/package.nix
index fc4e032ac81e..f283512b6c49 100644
--- a/pkgs/by-name/pq/pql/package.nix
+++ b/pkgs/by-name/pq/pql/package.nix
@@ -8,10 +8,12 @@ buildGoModule (finalAttrs: {
   pname = "pql";
   version = "0.2.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "runreveal";
     repo = "pql";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-/112LQfIkya/9hzq3nxtpdSarHIshPw4mezNcKm4xyI=";
   };
 
@@ -19,7 +21,6 @@ buildGoModule (finalAttrs: {
 
   ldflags = [
     "-s"
-    "-w"
   ];
 
   meta = {
