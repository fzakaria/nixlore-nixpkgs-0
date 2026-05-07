From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] lib.options: avoid an attrset merge
Date: Thu, 07 May 2026 20:25:29 +0000
Message-ID: <517802.patch.6d8e4761cdfa@nixpkgs.nixlore.dev>
In-Reply-To: <517802@nixpkgs.nixlore.dev>
References: <517802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517802/commits/6d8e4761cdfafdae07171d49fe77f51a526fb5d5
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/options.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/lib/options.nix b/lib/options.nix
index c92a31ad3d8d..cf6aee62ad2a 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -343,9 +343,7 @@ rec {
         description =
           "The ${name'} package to use." + (if extraDescription == "" then "" else " ") + extraDescription;
         type = with lib.types; (if nullable then nullOr else lib.id) package;
-      }
-      // optionalAttrs (example != null) {
-        example = literalExpression (
+        ${if example != null then "example" else null} = literalExpression (
           if isList example then "${pkgsText}.${showAttrPath example}" else example
         );
       }
