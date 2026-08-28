From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] stdenv/check-meta: cache the problem generators per config instance
Date: Fri, 28 Aug 2026 13:24:58 +0000
Message-ID: <557381.patch.e64714204264@nixpkgs.nixlore.dev>
In-Reply-To: <557381@nixpkgs.nixlore.dev>
References: <557381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557381/commits/e647142042648be3ed16c3378a330340e01f0f75
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is similar to how we use the genCheckProblems function for the
generic problem generation. Accessing multiple `meta.problems` fields
should become slightly cheaper now.
---
 pkgs/stdenv/generic/check-meta.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 08e2c7a37a09..2834e6c56a4a 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -450,6 +450,9 @@ let
   #   meta = checkMeta.commonMeta hostPlatform { inherit validity attrs pos references; };
   #   validity = checkMeta.assertValidity hostPlatform { inherit meta attrs; };
   commonMeta =
+    let
+      completeMetaProblems' = completeMetaProblems config;
+    in
     hostPlatform:
     let
       hasUnsupportedPlatform' = hasUnsupportedPlatform hostPlatform;
@@ -595,7 +598,7 @@ let
       unsupported = hasUnsupportedPlatform' attrs;
       insecure = isMarkedInsecure attrs;
 
-      problems = completeMetaProblems config attrs;
+      problems = completeMetaProblems' attrs;
 
       available =
         validity.valid != "no"
