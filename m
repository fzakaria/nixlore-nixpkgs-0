From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adaptivecpp: modernize
Date: Sat, 28 Nov 2026 23:17:47 +0000
Message-ID: <594779.patch.7dae456dcaaf@nixpkgs.nixlore.dev>
In-Reply-To: <594779@nixpkgs.nixlore.dev>
References: <594779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594779/commits/7dae456dcaafce63bf2de9e6cb7d04cf5774b171
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ad/adaptivecpp/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ad/adaptivecpp/package.nix b/pkgs/by-name/ad/adaptivecpp/package.nix
index 3b6f0ab73535..bc3f3247f8a4 100644
--- a/pkgs/by-name/ad/adaptivecpp/package.nix
+++ b/pkgs/by-name/ad/adaptivecpp/package.nix
@@ -30,11 +30,14 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "adaptivecpp";
   version = "25.10.0";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "AdaptiveCpp";
     repo = "AdaptiveCpp";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-Z3YuBtR6TVCLQHZCA88oA5N10SnLATVv0/cvb8xwZWs=";
+    hash = "sha256-Z3YuBtR6TVCLQHZCA88oA5N10SnLATVv0/cvb8xwZWs=";
   };
 
   # do not use old FindCUDA cmake module
@@ -163,6 +166,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     homepage = "https://github.com/AdaptiveCpp/AdaptiveCpp";
+    changelog = "https://github.com/AdaptiveCpp/AdaptiveCpp/releases/tag/${finalAttrs.src.tag}";
     description = "Multi-backend implementation of SYCL for CPUs and GPUs";
     mainProgram = "acpp";
     maintainers = with lib.maintainers; [ yboettcher ];
