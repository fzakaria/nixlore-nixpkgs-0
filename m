From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs.formats.vimAtoms: init
Date: Mon, 13 Oct 2025 12:51:55 +0000
Message-ID: <442722.rc2426262627@nixpkgs.nixlore.dev>
In-Reply-To: <442722.patch.da23c01b40bb@nixpkgs.nixlore.dev>
References: <442722@nixpkgs.nixlore.dev> <442722.patch.da23c01b40bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442722#discussion_r2426262627
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -1025,6 +1027,95 @@ optionalAttrs allowAliases aliases
> [...]
> +            in
> +            {
> +              inherit rawVim vimOr;
> +            }
> +            // mapAttrs (_name: type: vimOr type) types;
> +        };
> +
> +      generate = name: value: pkgs.writeText name (toVim value);

Does vim have any functionality we could use to verify the correctness of the syntax? Alternatively some sort of formatter or vimscript analyzer software? This would be especially useful considering the `mkRaw` function.
