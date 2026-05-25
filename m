From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] lib.attrsets.genAttrs: redefine genAttrs' logic inline
Date: Mon, 25 May 2026 03:59:23 +0000
Message-ID: <523872.patch.89a8033268e2@nixpkgs.nixlore.dev>
In-Reply-To: <523872@nixpkgs.nixlore.dev>
References: <523872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523872/commits/89a8033268e207083ad32bf04c73201fdec04580
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 932b66b9cfb6..e9a4fdeb1dce 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -1340,7 +1340,14 @@ rec {
 
     :::
   */
-  genAttrs = names: f: genAttrs' names (n: nameValuePair n (f n));
+  genAttrs =
+    names: f:
+    listToAttrs (
+      map (name: {
+        inherit name;
+        value = f name;
+      }) names
+    );
 
   /**
     Like `genAttrs`, but allows the name of each attribute to be specified in addition to the value.
