From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] lib.attrsets.getFirstOutput: use ? instead of hasAttr
Date: Mon, 25 May 2026 03:59:29 +0000
Message-ID: <523872.patch.24b77159debe@nixpkgs.nixlore.dev>
In-Reply-To: <523872@nixpkgs.nixlore.dev>
References: <523872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523872/commits/24b77159debed0cb44dcb66f8693fec42eeee865
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 712de98c6cf9..6f2b54c3252c 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -1970,7 +1970,7 @@ rec {
   getFirstOutput =
     candidates: pkg:
     let
-      outputs = builtins.filter (name: hasAttr name pkg) candidates;
+      outputs = builtins.filter (name: pkg ? ${name}) candidates;
     in
     if pkg.outputSpecified or false || outputs == [ ] then pkg else pkg.${head outputs};
 
