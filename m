From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Reapply "nixos/nixpkgs.config: make use of the module defined in config
Date: Sun, 09 Aug 2026 16:04:13 +0000
Message-ID: <523622.rc3744390589@nixpkgs.nixlore.dev>
In-Reply-To: <523622.rc3744380149@nixpkgs.nixlore.dev>
References: <523622@nixpkgs.nixlore.dev> <523622.rc3744380149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523622#discussion_r3744390589
X-GitHub-Login: jopejoe1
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

Replacing
```
builtins.path {
  path = pkgs.path;
  name = "source";
}
```
with just `pkgs.path` could work
