From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] buildEnv: support fixed-point arguments
Date: Sat, 28 Mar 2026 15:58:43 +0000
Message-ID: <432957.rc3004987815@nixpkgs.nixlore.dev>
In-Reply-To: <432957.rc3004962302@nixpkgs.nixlore.dev>
References: <432957@nixpkgs.nixlore.dev> <432957.rc3004962302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432957#discussion_r3004987815
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/buildenv/default.nix b/pkgs/build-support/buildenv/default.nix
> @@ -121,6 +121,10 @@ lib.makeOverridable (
>            (lib.remove null)
>          ];
>        in
> +      assert
> +        args ? name
> +        || (args ? pname && args ? version)
> +        || throw "buildEnv: expects arguments 'pname' and 'version', or 'name'";

I don't recall either. This showed up in a rebase and I kept it, perhaps erroneously.
