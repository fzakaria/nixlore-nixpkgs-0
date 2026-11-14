From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] odhcpd: init at 0-unstable-2026-11-08
Date: Sat, 14 Nov 2026 03:52:08 +0000
Message-ID: <586551.rc4571323811@nixpkgs.nixlore.dev>
In-Reply-To: <586551.rc4567753151@nixpkgs.nixlore.dev>
References: <586551@nixpkgs.nixlore.dev> <586551.rc4567753151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586551#discussion_r4571323811
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/odhcpd.nix b/nixos/modules/services/networking/odhcpd.nix
> @@ -0,0 +1,158 @@
> [...]
> +      // {
> +        description = "UCI configuration (section type, then section name, then options)";
> +      };
> +
> +    generate =
> +      name: value:
> +      let
> +        quote = v: lib.escapeShellArg (if lib.isBool v then (if v then "1" else "0") else toString v);

I think keeping `path` here makes more sense because this allows someone to use, say, `pkgs.writeShellScript` for leasetrigger.
