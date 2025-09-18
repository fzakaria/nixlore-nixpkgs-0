From: "Hans Joachim Kliemeck" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update check-meta.nix
Date: Thu, 18 Sep 2025 19:57:35 +0000
Message-ID: <444108.patch.e0b58f359f68@nixpkgs.nixlore.dev>
In-Reply-To: <444108@nixpkgs.nixlore.dev>
References: <444108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444108/commits/e0b58f359f689a4ee3f46c6109b778a668b3effe
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/check-meta.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 707c8def8acf..f762a6046522 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -721,9 +721,11 @@ let
           purl = if hasAllPURLParts purlParts then "pkg:${purlParts.type}/${purlParts.spec}" else null;
 
           v1 = {
-            inherit cpeParts possibleCPEs;
+            inherit
+              cpeParts
+              possibleCPEs
+              purlParts ;
             ${if cpe != null then "cpe" else null} = cpe;
-            ${if purlParts != { } then "purlParts" else null} = purlParts;
             ${if purl != null then "purl" else null} = purl;
           };
         in
