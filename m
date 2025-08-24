From: =?utf-8?q?L=C3=A9ana_=E6=B1=9F?= <leana.jiang+git@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] lib.attrsets.genAttrs: rewrite with lib.attrsets.genAttrs'
Date: Sun, 24 Aug 2025 10:35:33 +0000
Message-ID: <436434.patch.012c9a5649d6@nixpkgs.nixlore.dev>
In-Reply-To: <436434@nixpkgs.nixlore.dev>
References: <436434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436434/commits/012c9a5649d6af3ac36eb5d419efcb1bd0493f2f
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 00baca4e6d7d..f35d31be690a 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -1216,7 +1216,7 @@ rec {
 
     :::
   */
-  genAttrs = names: f: listToAttrs (map (n: nameValuePair n (f n)) names);
+  genAttrs = names: f: genAttrs' names (n: nameValuePair n (f n));
 
   /**
     Like `genAttrs`, but allows the name of each attribute to be specified in addition to the value.
