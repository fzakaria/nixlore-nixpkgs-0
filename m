From: "suorcd" <github@bobot.lol>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] angie: remove stale knownVulnerabilities warning
Date: Wed, 26 Aug 2026 17:11:16 +0000
Message-ID: <556784.patch.021350dc4c9f@nixpkgs.nixlore.dev>
In-Reply-To: <556784@nixpkgs.nixlore.dev>
References: <556784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556784/commits/021350dc4c9f95398e1c03089a3e47ec760fb7a6
X-GitHub-Login: suorcd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of #548875 to release-26.05. The angie 1.12.1 security bump already landed here, so the insufficient-maintenance warning is stale and falsely blocks angie builds on stable.

Not-cherry-picked-because: partial backport; only the knownVulnerabilities removal from #548875 applies to this release branch
---
 pkgs/servers/http/angie/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/servers/http/angie/default.nix b/pkgs/servers/http/angie/default.nix
index e6445dc79297..2fb438ea538a 100644
--- a/pkgs/servers/http/angie/default.nix
+++ b/pkgs/servers/http/angie/default.nix
@@ -43,8 +43,5 @@ callPackage ../nginx/generic.nix args rec {
     license = lib.licenses.bsd2;
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ izorkin ];
-    knownVulnerabilities = [
-      "angie is insufficiently maintained in nixpkgs. Security updates are frequently delayed. Please consider stepping up as maintainer or switching to an alternative."
-    ];
   };
 }
