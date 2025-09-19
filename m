From: "yaitskov" <yaitskov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.callHackageDirect: add optional candidate attribute
Date: Fri, 19 Sep 2025 17:14:59 +0000
Message-ID: <444084.c3313032703@nixpkgs.nixlore.dev>
In-Reply-To: <444084@nixpkgs.nixlore.dev>
References: <444084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444084#issuecomment-3313032703
X-GitHub-Login: yaitskov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess if you have a slow connection just get `pkgs.nixfmt` and run it on the file you touched. The default `shell.nix` downloads a excessive amount of things.

```
nix-shell -p pkgs.nixfmt
nixfmt pkgs/development/haskell-modules/make-package-set.nix
```

It seems nixfmt touches too much - the whole file reindented:

```
diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
index 2d25406d8a4b..3df0513cf62a 100644
--- a/pkgs/development/haskell-modules/make-package-set.nix
+++ b/pkgs/development/haskell-modules/make-package-set.nix
@@ -2,42 +2,41 @@
 # a full package set out of that.
 
 {
-  # package-set used for build tools (all of nixpkgs)
-  buildPackages,
+# package-set used for build tools (all of nixpkgs)
+buildPackages,
 
-  # A haskell package set for Setup.hs, compiler plugins, and similar
-  # build-time uses.
-  buildHaskellPackages,
+# A haskell package set for Setup.hs, compiler plugins, and similar
+# build-time uses.
+buildHaskellPackages,
 
-  # package-set used for non-haskell dependencies (all of nixpkgs)
-  pkgs,
+# package-set used for non-haskell dependencies (all of nixpkgs)
+pkgs,
```

etc

Is it expected?
@sternenseemann
