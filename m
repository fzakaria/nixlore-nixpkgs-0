From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.warnOnInstantiate: only warn when instantiating
Date: Fri, 03 Jul 2026 16:10:38 +0000
Message-ID: <538143.rc3520946677@nixpkgs.nixlore.dev>
In-Reply-To: <538143.patch.45b1d86440bf@nixpkgs.nixlore.dev>
References: <538143@nixpkgs.nixlore.dev> <538143.patch.45b1d86440bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538143#discussion_r3520946677
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/derivations.nix b/lib/derivations.nix
> @@ -254,19 +266,14 @@ in
> [...]
> -      drvToWrap = removeAttrs drv [
> -        "meta"
> -        "name"
> -        "type"
> -        "outputName"
> -      ];
> +      outputs = drv.outputs or [ ];
> +      paths = map (output: output + "Path") outputs ++ optional (drv ? drvPath) "drvPath";

Isn't this not how derivations work?
```nix
nix-repl> pkgs.git.outputs
[
  "out"
  "doc"
  "debug"
]

nix-repl> pkgs.git.debugPath
error: attribute 'debugPath' missing
       at «string»:1:10:
            1| pkgs.git.debugPath
```
