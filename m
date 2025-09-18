From: "Hans Joachim Kliemeck" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update check-meta.nix
Date: Thu, 18 Sep 2025 19:57:34 +0000
Message-ID: <444108.patch.fa312dd0123b@nixpkgs.nixlore.dev>
In-Reply-To: <444108@nixpkgs.nixlore.dev>
References: <444108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444108/commits/fa312dd0123bc5f96f9346949ca032f147945c88
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/check-meta.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index a8aa1af694d6..707c8def8acf 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -723,10 +723,8 @@ let
           v1 = {
             inherit cpeParts possibleCPEs;
             ${if cpe != null then "cpe" else null} = cpe;
+            ${if purlParts != { } then "purlParts" else null} = purlParts;
             ${if purl != null then "purl" else null} = purl;
-          }
-          // optionalAttrs (purlParts != { }) {
-            inherit purlParts;
           };
         in
         v1
