From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/16] stdenv/meta-types: support non-strings in enums
Date: Thu, 14 May 2026 19:12:27 +0000
Message-ID: <520174.patch.bbad0fcf206f@nixpkgs.nixlore.dev>
In-Reply-To: <520174@nixpkgs.nixlore.dev>
References: <520174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520174/commits/bbad0fcf206fe30c5ac8e404a05557ba450a45b7
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/meta-types.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/lib/meta-types.nix b/lib/meta-types.nix
index 73512531ae44..1d67f5f063e8 100644
--- a/lib/meta-types.nix
+++ b/lib/meta-types.nix
@@ -173,10 +173,10 @@ lib.fix (self: {
 
   enum =
     values:
-    assert isList values && all isString values;
+    assert isList values;
     {
-      name = "enum<${concatStringsSep "," values}>";
-      verify = v: isString v && elem v values;
+      name = if all isString values then "enum<${concatStringsSep "," values}>" else "enum";
+      verify = v: elem v values;
     };
 
   record =
