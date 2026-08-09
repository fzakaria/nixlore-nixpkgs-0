From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Reapply "nixos/nixpkgs.config: make use of the module defined in config
Date: Sun, 09 Aug 2026 16:00:03 +0000
Message-ID: <523622.rc3744380149@nixpkgs.nixlore.dev>
In-Reply-To: <523622.patch.e701ff054bbf@nixpkgs.nixlore.dev>
References: <523622@nixpkgs.nixlore.dev> <523622.patch.e701ff054bbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523622#discussion_r3744380149
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
> @@ -128,6 +128,26 @@ in
> [...]
> +      ''
> +        export HOME=$TMPDIR
> +        nix-unit --eval-store "$HOME" ${./config-nix-unit.nix} \
> +          --arg nixpkgsPath "${
> +            builtins.path {
> +              path = pkgs.path;
> +              name = "source";
> +            }

indeed, this seems to force a copy to the store even:

```
nix-repl> tests.config-nix-unit.buildCommand
copying '/home/pbsds/repos/nixpkgs/master' to the store
"export HOME=$TMPDIR\nnix-unit --eval-store \"$HOME\" /nix/store/c5p09ygrnyxkaih05v2j041fshgbi92w-config-nix-unit.nix \\\n  --arg nixpkgsPath \"/nix/store/y2c34qvwxgyafm9fn2rcp1z0ll9qvi2l-source\"\nmkdir $out\n"
```
