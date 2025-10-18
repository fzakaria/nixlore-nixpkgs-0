From: "Hans Joachim Kliemeck" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stdenv: pURL implementation - fix checkMeta
Date: Sat, 18 Oct 2025 18:39:23 +0000
Message-ID: <453291.patch.18a1abdba0c6@nixpkgs.nixlore.dev>
In-Reply-To: <453291@nixpkgs.nixlore.dev>
References: <453291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453291/commits/18a1abdba0c6053742b7fd3594b6616ef0ca9699
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/check-meta.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 3a35b750d5f3..a25664683567 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -713,6 +713,7 @@ let
                 }
               ) possibleCPEPartsFuns;
 
+          evaluateSrc = !isMarkedBroken attrs && !hasUnsupportedPlatform attrs;
           purlParts = attrs.meta.identifiers.purlParts or { };
           purlPartsFormatted =
             if purlParts ? type && purlParts ? spec then "pkg:${purlParts.type}/${purlParts.spec}" else null;
@@ -722,6 +723,8 @@ let
             # 1) locally set through API
             if purlPartsFormatted != null then
               purlPartsFormatted
+            else if !evaluateSrc then
+              null
             else
               # 2) locally overwritten through meta.identifiers.purl
               (attrs.src.meta.identifiers.purl or null);
@@ -733,6 +736,8 @@ let
               # 2) locally set through API
               if purlPartsFormatted != null then
                 [ purlPartsFormatted ]
+              else if !evaluateSrc then
+                [ ]
               else
                 # 3) src.meta.PURL
                 (attrs.src.meta.identifiers.purls or (
