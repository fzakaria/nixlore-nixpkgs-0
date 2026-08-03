From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] check-meta: partially apply platform logic as much as possible
Date: Mon, 03 Aug 2026 18:46:42 +0000
Message-ID: <548898.patch.db1fbad58f5c@nixpkgs.nixlore.dev>
In-Reply-To: <548898@nixpkgs.nixlore.dev>
References: <548898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548898/commits/db1fbad58f5cb4578d2c74375ae14b113f89ba7d
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/check-meta.nix | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 347cc907add6..62e0a32e3918 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -141,15 +141,21 @@ let
     else
       hostPlatform:
       let
-        inherit (hostPlatform) system;
-        # in almost all cases, meta.platforms is a simple list of strings, and we
-        # can just check if it contains the current system. we only run the more
-        # intensive platformMatch if necessary
-        anyHostPlatform = list: elem system list || any (platformMatch hostPlatform) list;
+        containsHostSystem = elem hostPlatform.system;
+        matchesHostPlatform = any (platformMatch hostPlatform);
       in
       pkg:
-      pkg ? meta.platforms && !(anyHostPlatform pkg.meta.platforms)
-      || pkg ? meta.badPlatforms && anyHostPlatform pkg.meta.badPlatforms;
+      # in almost all cases, platforms are a simple list of strings, and we
+      # can just check if they contains the current system. we only run the more
+      # intensive platformMatch if necessary
+      (
+        pkg ? meta.platforms
+        && !(containsHostSystem pkg.meta.platforms || matchesHostPlatform pkg.meta.platforms)
+      )
+      || (
+        pkg ? meta.badPlatforms
+        && (containsHostSystem pkg.meta.badPlatforms || matchesHostPlatform pkg.meta.badPlatforms)
+      );
 
   isMarkedInsecure =
     attrs: attrs ? meta.knownVulnerabilities && attrs.meta.knownVulnerabilities != [ ];
