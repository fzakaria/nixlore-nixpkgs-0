From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/spice-vdagent: Fix desktop resize with user service
Date: Mon, 31 Aug 2026 18:47:59 +0000
Message-ID: <542968.rc3897361662@nixpkgs.nixlore.dev>
In-Reply-To: <542968.patch.dce865327e58@nixpkgs.nixlore.dev>
References: <542968@nixpkgs.nixlore.dev> <542968.patch.dce865327e58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542968#discussion_r3897361662
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/spice-vdagentd.nix b/nixos/modules/services/misc/spice-vdagentd.nix
> @@ -29,5 +29,18 @@ in
> [...]
> +      description = "Spice guest session agent";
> +      documentation = [ "man:spice-vdagent(1)" ];
> +      unitConfig.ConditionPathExists = "/run/spice-vdagentd/spice-vdagent-sock";
> +      after = [ "graphical-session.target" ];
> +      partOf = [ "graphical-session.target" ];
> +      wantedBy = [ "graphical-session.target" ];
> +      serviceConfig = {
> +        ExecStart = "${pkgs.spice-vdagent}/bin/spice-vdagent -x";

```suggestion
        ExecStart = "${lib.getExe pkgs.spice-vdagent} -x";
```
