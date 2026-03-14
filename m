From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.types: use isType for optionType
Date: Sat, 14 Mar 2026 23:19:44 +0000
Message-ID: <499943.patch.fe137784962d@nixpkgs.nixlore.dev>
In-Reply-To: <499943@nixpkgs.nixlore.dev>
References: <499943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499943/commits/fe137784962d31dd7164b2094618a4c53d52e3a7
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: cinereal <cinereal@riseup.net>
---
 lib/types.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/types.nix b/lib/types.nix
index 4a859694a6e8..25286303f11e 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -1185,7 +1185,7 @@ rec {
     name = "optionType";
     description = "optionType";
     descriptionClass = "noun";
-    check = value: value._type or null == "option-type";
+    check = isType "option-type";
     merge =
       loc: defs:
       if length defs == 1 then
