From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/dnscache: run under systemd natively without mutable state
Date: Sat, 17 Oct 2026 14:38:14 +0000
Message-ID: <574229.rc4303057886@nixpkgs.nixlore.dev>
In-Reply-To: <574229.rc4289889938@nixpkgs.nixlore.dev>
References: <574229@nixpkgs.nixlore.dev> <574229.rc4289889938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574229#discussion_r4303057886
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnscache.nix b/nixos/modules/services/networking/dnscache.nix
> @@ -89,6 +90,22 @@ in
> [...]
> +          Shell commands run after the dnscache root directory has been
> +          assembled. They execute during the build of the root with the
> +          directory available as `$out`, allowing extra files to be
> +          created.
> +        '';
> +        example = lib.literalExpression ''
> +          '''
> +            echo 1.2.3.4 > "$out/servers/example.org"

Hm ... I'm not sure what the general philosophy of NixOS modules is WRT supporting out-of-tree patches to the underlying packages ... are there any docs about this, or even other examples in the nixpkgs repo?
