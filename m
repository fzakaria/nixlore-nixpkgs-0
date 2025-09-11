From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: fix local full eval
Date: Thu, 11 Sep 2025 14:17:13 +0000
Message-ID: <442035.rc2341096830@nixpkgs.nixlore.dev>
In-Reply-To: <442035.rc2340939704@nixpkgs.nixlore.dev>
References: <442035@nixpkgs.nixlore.dev> <442035.rc2340939704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442035#discussion_r2341096830
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/default.nix b/ci/eval/compare/default.nix
> @@ -13,7 +13,7 @@
>    byName ? false,
>  }:
>  let
> -  combined = builtins.storePath combinedDir;
> +  combined = if lib.isPath combinedDir then builtins.storePath combinedDir else combinedDir;

I guess I'm misunderstanding something here.

`./baseline` will be a path, but it is unlikely to be a store path unless the CWD is in the store:
```
$ nix-instantiate --eval --arg baseline ./baseline --expr '{baseline}: baseline'
/home/matt/baseline

$ nix-instantiate --eval --arg baseline ./baseline --expr '{baseline}: builtins.isPath baseline'
true

$ nix-instantiate --eval --arg baseline ./baseline --expr '{baseline}: builtins.storePath baseline'
error:
       … while calling the 'storePath' builtin
         at «string»:1:13:
            1| {baseline}: builtins.storePath baseline
             |             ^

       error: path '/home/matt/baseline' is not in the Nix store
```
It is another thing to say `./baseline` may be a symlink that resolves to a store path - is that what you mean when you say it is assumed to be a store path?
```
$ nix-build '<nixpkgs>' -A hello --out-link baseline
/nix/store/s9p0adfpzarzfa5kcnqhwargfwiq8qmj-hello-2.12.2

$ nix-instantiate --eval --arg baseline ./baseline --expr '{baseline}: baseline'
/home/matt/baseline

$ nix-instantiate --eval --arg baseline ./baseline --expr '{baseline}: builtins.isPath baseline'
true

$ nix-instantiate --eval --arg baseline ./baseline --expr '{baseline}: builtins.storePath baseline'
"/nix/store/s9p0adfpzarzfa5kcnqhwargfwiq8qmj-hello-2.12.2"
```
> We don't have any use-case for non-store paths here.

Then I don't understand what the `else` branch is for. Should it throw?
