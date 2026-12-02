From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] lib/options/mkOption: cache option type information
Date: Wed, 02 Dec 2026 06:58:52 +0000
Message-ID: <596454.patch.b70d1c8a5b97@nixpkgs.nixlore.dev>
In-Reply-To: <596454@nixpkgs.nixlore.dev>
References: <596454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596454/commits/b70d1c8a5b9725424242546b1d6d58eca8da5142
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/options.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/lib/options.nix b/lib/options.nix
index 158cbac09613..db167739e7d4 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -138,6 +138,11 @@ rec {
     :::
   */
   mkOption =
+    let
+      markAsOption = {
+        _type = "option";
+      };
+    in
     {
       default ? null,
       defaultText ? null,
@@ -150,7 +155,7 @@ rec {
       visible ? null,
       readOnly ? null,
     }@attrs:
-    attrs // { _type = "option"; };
+    attrs // markAsOption;
 
   /**
     Creates an option declaration with a default value of `false`, and can be defined to `true`.
