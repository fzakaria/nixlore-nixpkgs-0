From: "linyinfeng" <linyinfeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recursiveGetAttrsetWithJqPrefix: fix top level values
Date: Sat, 16 Aug 2025 12:32:59 +0000
Message-ID: <434171.c3193641581@nixpkgs.nixlore.dev>
In-Reply-To: <434171@nixpkgs.nixlore.dev>
References: <434171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434171#issuecomment-3193641581
X-GitHub-Login: linyinfeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the real problem is that the original `recursiveGetAttrsetWithJqPrefix` is not correct.

My fix:

```diff
diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
index 251e0460dd03..35f5853e3f66 100644
--- a/nixos/lib/utils.nix
+++ b/nixos/lib/utils.nix
@@ -219,14 +219,14 @@ let
               let
                 escapedName = ''"${replaceStrings [ ''"'' "\\" ] [ ''\"'' "\\\\" ] name}"'';
               in
-              recurse (prefix + "." + escapedName) item.${name}
+              recurse (prefix + (if prefix == "." then "" else ".") + escapedName) item.${name}
             ) (attrNames item)
           else if isList item then
             imap0 (index: item: recurse (prefix + "[${toString index}]") item) item
           else
             [ ];
       in
-      listToAttrs (flatten (recurse "" item));
+      listToAttrs (flatten (recurse "." item));
 
     /*
       Takes an attrset and a file path and generates a bash snippet that

```

Some test cases that will broken under the original implementation:

1. ```nix
   recursiveGetAttrsetWithJqPrefix [
     {
       example = [
         {
           irrelevant = "not interesting";
         }
         {
           ignored = "ignored attr";
           relevant = {
             secret = {
               _secret = "/path/to/secret";
               quote = true;
             };
           };
         }
       ];
     }
   ] "_secret"
   ```

2. ```nix
   recursiveGetAttrsetWithJqPrefix {
     secret = {
       _secret = "/path/to/secret";
       quote = true;
     };
   } "_secret"
   ```
