From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] build-support/php: don't override meta.platforms
Date: Wed, 22 Jul 2026 21:19:44 +0000
Message-ID: <544690.patch.7bf6274c72ac@nixpkgs.nixlore.dev>
In-Reply-To: <544690@nixpkgs.nixlore.dev>
References: <544690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544690/commits/7bf6274c72ac333404d4f721855928ec3952f4d4
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/php/builders/v2/build-composer-project.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/php/builders/v2/build-composer-project.nix b/pkgs/build-support/php/builders/v2/build-composer-project.nix
index f3cff848ddab..8654c0d7a4f7 100644
--- a/pkgs/build-support/php/builders/v2/build-composer-project.nix
+++ b/pkgs/build-support/php/builders/v2/build-composer-project.nix
@@ -111,7 +111,7 @@ let
       };
 
       meta = meta // {
-        platforms = lib.platforms.all;
+        platforms = meta.platforms or lib.platforms.all;
       };
     };
 in
