From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/printers: collect provisioning into CUPS' `ExecStartPost`
Date: Tue, 15 Sep 2026 07:29:05 +0000
Message-ID: <558981.rc4013092761@nixpkgs.nixlore.dev>
In-Reply-To: <558981.rc4012609593@nixpkgs.nixlore.dev>
References: <558981@nixpkgs.nixlore.dev> <558981.rc4012609593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558981#discussion_r4013092761
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/printers.nix b/nixos/modules/hardware/printers.nix
> @@ -360,84 +278,141 @@ in
> [...]
> +              args:
> +              let
> +                # -d, -p and -x are subcommands that must be specified at the start.
> +                argsDpx = lib.intersectAttrs {
> +                  d = true;
> +                  p = true;
> +                  x = true;
> +                } args;

This unfortunately does not work when not all three are present.
