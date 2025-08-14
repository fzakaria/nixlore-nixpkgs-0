From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitFull: fix cross compilation evaluate and build
Date: Thu, 14 Aug 2025 22:38:14 +0000
Message-ID: <432788.rc2277857695@nixpkgs.nixlore.dev>
In-Reply-To: <432788.rc2277850954@nixpkgs.nixlore.dev>
References: <432788@nixpkgs.nixlore.dev> <432788.rc2277850954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432788#discussion_r2277857695
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1202,9 +1202,9 @@ with pkgs;
>  
>    # The full-featured Git.
>    gitFull = git.override {
> -    svnSupport = true;
> +    svnSupport = stdenv.buildPlatform == stdenv.hostPlatform;

Because otherwise:

```
$ nix build -Lf. pkgsCross.aarch64-multiplatform.gitFull
error:
       … while calling a functor (an attribute set with a '__functor' attribute)
         at /home/doron/repos/nixpkgs/pkgs/top-level/all-packages.nix:1204:13:
         1203|   # The full-featured Git.
         1204|   gitFull = git.override {
             |             ^
         1205|     svnSupport = true;

       … while calling a functor (an attribute set with a '__functor' attribute)
         at /home/doron/repos/nixpkgs/lib/customisation.nix:169:45:
          168|         # Re-call the function but with different arguments
          169|         overrideArgs = mirrorArgs (newArgs: makeOverridable f (overrideWith newArgs));
             |                                             ^
          170|         # Change the result of the function call by applying g to it

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: assertion '(sendEmailSupport -> perlSupport)' failed
       at /home/doron/repos/nixpkgs/pkgs/applications/version-management/git/default.nix:59:1:
           58| assert osxkeychainSupport -> stdenv.hostPlatform.isDarwin;
           59| assert sendEmailSupport -> perlSupport;
             | ^
           60| assert svnSupport -> perlSupport;
```

And:

https://github.com/NixOS/nixpkgs/blob/7ef1b4163ad6c893571bec4ebec81b6fa2fc2041/pkgs/applications/version-management/git/default.nix#L36

But `gitFull` from some reason enabled that unconditionally.
