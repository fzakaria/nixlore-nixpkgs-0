From: "Hans Joachim Kliemeck" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stdenv: PURL - fix throws cases
Date: Sat, 18 Oct 2025 18:39:24 +0000
Message-ID: <453291.patch.7f814e1a4436@nixpkgs.nixlore.dev>
In-Reply-To: <453291@nixpkgs.nixlore.dev>
References: <453291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453291/commits/7f814e1a4436845d1417291719dbb936c25b6a4e
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/check-meta.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index a25664683567..b9e236757345 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -723,7 +723,7 @@ let
             # 1) locally set through API
             if purlPartsFormatted != null then
               purlPartsFormatted
-            else if !evaluateSrc then
+            else if !evaluateSrc || !(builtins.tryEval attrs.src or null).success then
               null
             else
               # 2) locally overwritten through meta.identifiers.purl
@@ -736,7 +736,11 @@ let
               # 2) locally set through API
               if purlPartsFormatted != null then
                 [ purlPartsFormatted ]
-              else if !evaluateSrc then
+              else if
+                !evaluateSrc
+                || !(builtins.tryEval attrs.src or [ ]).success
+                || !(builtins.tryEval attrs.srcs or [ ]).success
+              then
                 [ ]
               else
                 # 3) src.meta.PURL
