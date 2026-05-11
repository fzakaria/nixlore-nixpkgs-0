From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/17] lib.strings.cmakeBool: inline two function calls
Date: Mon, 11 May 2026 17:27:46 +0000
Message-ID: <519085.patch.f9c9f70a40a9@nixpkgs.nixlore.dev>
In-Reply-To: <519085@nixpkgs.nixlore.dev>
References: <519085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519085/commits/f9c9f70a40a99eccafcf2f5fb408bd2958befa6c
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can live with a function like boolToString being used, but if we're
immediately modifying its output, we should homeroll it.
---
 lib/strings.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index ca232cc655b8..0bb8e80799f8 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -2200,7 +2200,7 @@ rec {
   cmakeBool =
     condition: flag:
     assert (lib.isBool flag);
-    cmakeOptionType "bool" condition (lib.toUpper (lib.boolToString flag));
+    cmakeOptionType "bool" condition (if flag then "TRUE" else "FALSE");
 
   /**
     Create a `"-D<feature>:STRING=<value>"` string that can be passed to typical
