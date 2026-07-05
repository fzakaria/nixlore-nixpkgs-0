From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/temporal-ui: init module
Date: Sun, 05 Jul 2026 16:25:09 +0000
Message-ID: <538339.rc3525221902@nixpkgs.nixlore.dev>
In-Reply-To: <538339.patch.385f5195a9ac@nixpkgs.nixlore.dev>
References: <538339@nixpkgs.nixlore.dev> <538339.patch.385f5195a9ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538339#discussion_r3525221902
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/temporal-ui/default.nix b/nixos/modules/services/cluster/temporal-ui/default.nix
> @@ -0,0 +1,132 @@
> [...]
> +      description = "Temporal Web UI server";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" ];
> +      inherit (cfg) restartIfChanged;
> +      restartTriggers = [ config.environment.etc."temporal-ui/config/base.yaml".source ];
> +      serviceConfig = {
> +        ExecStart = ''
> +          ${lib.getExe cfg.package} --root /etc/temporal-ui start

Looks good to me. Just a small note: for symmetry, we should probably update the temporal service to use `--root /etc/temporal` instead of `--root /`, but that's something to do on a separate PR.
