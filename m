From: "Hans Joachim Kliemeck" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] optimization 2
Date: Thu, 18 Sep 2025 19:57:33 +0000
Message-ID: <444108.patch.09d1d5a14d64@nixpkgs.nixlore.dev>
In-Reply-To: <444108@nixpkgs.nixlore.dev>
References: <444108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444108/commits/09d1d5a14d6429778ea0a1cc865737ad02e6ac25
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/check-meta.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 4dbc7dd0520a..a8aa1af694d6 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -721,13 +721,12 @@ let
           purl = if hasAllPURLParts purlParts then "pkg:${purlParts.type}/${purlParts.spec}" else null;
 
           v1 = {
-            inherit
-              cpeParts
-              possibleCPEs
-              purlParts
-              ;
+            inherit cpeParts possibleCPEs;
             ${if cpe != null then "cpe" else null} = cpe;
             ${if purl != null then "purl" else null} = purl;
+          }
+          // optionalAttrs (purlParts != { }) {
+            inherit purlParts;
           };
         in
         v1
