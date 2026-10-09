From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] lib/generators/mkKeyValueDefault: cache separator escaping
Date: Fri, 09 Oct 2026 20:21:47 +0000
Message-ID: <572234.patch.4480458fc3c1@nixpkgs.nixlore.dev>
In-Reply-To: <572234@nixpkgs.nixlore.dev>
References: <572234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572234/commits/4480458fc3c1505b3a56f977d7e47aa99bdbbefe
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/generators.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/lib/generators.nix b/lib/generators.nix
index e1302fde2b25..d7097416fa82 100644
--- a/lib/generators.nix
+++ b/lib/generators.nix
@@ -164,8 +164,11 @@ rec {
     {
       mkValueString ? mkValueStringDefault { },
     }:
-    sep: k: v:
-    "${escape [ sep ] k}${sep}${mkValueString v}";
+    sep:
+    let
+      escapeSeparator = escape [ sep ];
+    in
+    k: v: "${escapeSeparator k}${sep}${mkValueString v}";
 
   ## -- FILE FORMAT GENERATORS --
 
