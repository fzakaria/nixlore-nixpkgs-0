From: "suorcd" <github@bobot.lol>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] angie: refactor
Date: Mon, 03 Aug 2026 16:56:29 +0000
Message-ID: <548875.patch.9f4391b1d34b@nixpkgs.nixlore.dev>
In-Reply-To: <548875@nixpkgs.nixlore.dev>
References: <548875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548875/commits/9f4391b1d34b02c1b19cb23abd6f79ebef3c87a6
X-GitHub-Login: suorcd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: opencode deepseek-v4-pro
---
 pkgs/servers/http/angie/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/http/angie/default.nix b/pkgs/servers/http/angie/default.nix
index e6445dc79297..34a756a2b3b7 100644
--- a/pkgs/servers/http/angie/default.nix
+++ b/pkgs/servers/http/angie/default.nix
@@ -39,12 +39,10 @@ callPackage ../nginx/generic.nix args rec {
 
   meta = {
     description = "Angie is an efficient, powerful, and scalable web server that was forked from nginx";
-    homepage = "https://angie.software/en/";
+    homepage = "https://en.angie.software/";
+    mainProgram = "angie";
     license = lib.licenses.bsd2;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ izorkin ];
-    knownVulnerabilities = [
-      "angie is insufficiently maintained in nixpkgs. Security updates are frequently delayed. Please consider stepping up as maintainer or switching to an alternative."
-    ];
+    maintainers = with lib.maintainers; [ izorkin suorcd ];
   };
 }
