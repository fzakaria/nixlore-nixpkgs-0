From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] lib.attrsets.getFirstOutput: inline variable
Date: Mon, 25 May 2026 03:59:28 +0000
Message-ID: <523872.patch.26ddb0d85727@nixpkgs.nixlore.dev>
In-Reply-To: <523872@nixpkgs.nixlore.dev>
References: <523872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523872/commits/26ddb0d85727164a04a8113b384b813e027230d2
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 7ea955263677..712de98c6cf9 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -1971,9 +1971,8 @@ rec {
     candidates: pkg:
     let
       outputs = builtins.filter (name: hasAttr name pkg) candidates;
-      output = builtins.head outputs;
     in
-    if pkg.outputSpecified or false || outputs == [ ] then pkg else pkg.${output};
+    if pkg.outputSpecified or false || outputs == [ ] then pkg else pkg.${head outputs};
 
   /**
     Get a package's `bin` output.
