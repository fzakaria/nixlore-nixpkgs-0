From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromSavannah: deprecate
Date: Fri, 22 Aug 2025 22:29:22 +0000
Message-ID: <435964.rc2294866179@nixpkgs.nixlore.dev>
In-Reply-To: <435964.rc2294816439@nixpkgs.nixlore.dev>
References: <435964@nixpkgs.nixlore.dev> <435964.rc2294816439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435964#discussion_r2294866179
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -687,7 +687,10 @@ with pkgs;
>  
>    fetchFromBitbucket = callPackage ../build-support/fetchbitbucket { };
>  
> -  fetchFromSavannah = callPackage ../build-support/fetchsavannah { };
> +  fetchFromSavannah =
> +    lib.warn "`fetchFromSavannah` is deprecated and will be removed in a future release." callPackage
> +      ../build-support/fetchsavannah
> +      { };

Yes, on the `fetchzip`.

```diff
diff --git i/pkgs/build-support/fetchsavannah/default.nix w/pkgs/build-support/fetchsavannah/default.nix
index 475f2bdb4fd1..a4d3b6c9b1d8 100644
--- i/pkgs/build-support/fetchsavannah/default.nix
+++ w/pkgs/build-support/fetchsavannah/default.nix
@@ -12,23 +12,28 @@ lib.makeOverridable (
     name ? repoRevToNameMaybe repo rev "savannah",
     ... # For hash agility
   }@args:
-  fetchzip (
-    {
-      inherit name;
-      url =
-        let
-          repo' = lib.last (lib.strings.splitString "/" repo); # support repo like emacs/elpa
-        in
-        "https://cgit.git.savannah.gnu.org/cgit/${repo}.git/snapshot/${repo'}-${rev}.tar.gz";
-      meta.homepage = "https://cgit.git.savannah.gnu.org/cgit/${repo}.git/";
-      passthru.gitRepoUrl = "https://cgit.git.savannah.gnu.org/git/${repo}.git";
-    }
-    // removeAttrs args [
-      "repo"
-      "rev"
-    ]
-  )
-  // {
-    inherit rev;
-  }
+  let
+    result =
+      fetchzip (
+        {
+          inherit name;
+          url =
+            let
+              repo' = lib.last (lib.strings.splitString "/" repo); # support repo like emacs/elpa
+            in
+            "https://cgit.git.savannah.gnu.org/cgit/${repo}.git/snapshot/${repo'}-${rev}.tar.gz";
+          meta.homepage = "https://cgit.git.savannah.gnu.org/cgit/${repo}.git/";
+          passthru.gitRepoUrl = "https://cgit.git.savannah.gnu.org/git/${repo}.git";
+        }
+        // removeAttrs args [
+          "repo"
+          "rev"
+        ]
+      )
+      // {
+        inherit rev;
+      };
+  in
+  lib.warnOnInstantiate "`fetchFromSavannah` is deprecated and will be removed in a future
+release." result
 )
```
