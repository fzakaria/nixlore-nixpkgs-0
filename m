From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] lib.generators.toGitINI: move escape logic outside of hot loop
Date: Thu, 21 May 2026 22:33:26 +0000
Message-ID: <522818.patch.9b4dde7ebaa5@nixpkgs.nixlore.dev>
In-Reply-To: <522818@nixpkgs.nixlore.dev>
References: <522818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522818/commits/9b4dde7ebaa50349c2c3bd8d0f5dc0cc2a31d0ec
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/generators.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/lib/generators.nix b/lib/generators.nix
index 9361404a5a0e..b742797bb627 100644
--- a/lib/generators.nix
+++ b/lib/generators.nix
@@ -394,11 +394,10 @@ rec {
           ''${head sections} "${concatStringsSep "." (tail sections)}"'';
 
       mkValueString =
-        v:
         let
-          escapedV = ''"${replaceStrings [ "\n" "	" ''"'' "\\" ] [ "\\n" "\\t" ''\"'' "\\\\" ] v}"'';
+          escape = replaceStrings [ "\n" "	" ''"'' "\\" ] [ "\\n" "\\t" ''\"'' "\\\\" ];
         in
-        mkValueStringDefault { } (if isString v then escapedV else v);
+        v: mkValueStringDefault { } (if isString v then ''"${escape v}"'' else v);
 
       # generation for multiple ini values
       mkKeyValue =
