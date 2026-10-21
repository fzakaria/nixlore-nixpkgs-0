From: "Diax170" <Diax170@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bezel: 1.0.0 -> 1.1.0, nixos/bezel: init
Date: Wed, 21 Oct 2026 03:54:39 +0000
Message-ID: <534821.rc4332872007@nixpkgs.nixlore.dev>
In-Reply-To: <534821.patch.b7c283c3ef09@nixpkgs.nixlore.dev>
References: <534821@nixpkgs.nixlore.dev> <534821.patch.b7c283c3ef09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534821#discussion_r4332872007
X-GitHub-Login: Diax170
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261021035439.TWmbZ6eecX2csXy1Zjyvo_4HnKelHZFF9bZezFgFRyM@z>

> diff --git a/nixos/modules/services/hardware/bezel.nix b/nixos/modules/services/hardware/bezel.nix
> @@ -0,0 +1,68 @@
> [...]
> +      wantedBy = [ "default.target" ];
> +      serviceConfig = {
> +        ExecStart = lib.getExe cfg.package;
> +        Restart = "always";
> +        RestartSec = 3;
> +      };
> +      # Gesture commands run through `sh -c`
> +      path = [ pkgs.bashNonInteractive ] ++ cfg.extraPackages;

I think `pkgs.bashNonInteractive` is unnecessary here because bezel already includes a [patch](https://github.com/Indra55/bezel/blob/main/flake.nix#L57)
