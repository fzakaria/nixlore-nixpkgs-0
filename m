From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: drop taglib_1
Date: Tue, 08 Dec 2026 13:14:53 +0000
Message-ID: <598705.c7518104636@nixpkgs.nixlore.dev>
In-Reply-To: <598705@nixpkgs.nixlore.dev>
References: <598705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598705#issuecomment-7518104636
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe `chickenPackages_5.chicken` is actually `chickenPackages_5.chickenEggs.taglib`, in which case it's fine for it to be marked broken when `taglib_1` is gone.  Something like:

```patch
--- a/pkgs/development/compilers/chicken/5/overrides.nix
+++ b/pkgs/development/compilers/chicken/5/overrides.nix
@@ -292,13 +292,8 @@ in
             --replace-fail '-I/usr/local/include/subversion-1' "-I${aprUtilInclude} -I${svnInclude}"
         '';
     };
-  taglib =
-    old:
-    (addToBuildInputs [ pkgs.zlib pkgs.taglib_1 ] old)
-    // (
-      # needed for tablib-config to be in PATH
-      addToNativeBuildInputs pkgs.taglib_1 old
-    );
+  # taglib_1 has been removed
+  taglib = broken;
   tokyocabinet =
     old:
     (addToBuildInputs pkgs.tokyocabinet old)
```
