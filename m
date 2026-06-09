From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] castsponsorskip: init at 0.8.3, nixos/castsponsorskip: init
Date: Tue, 09 Jun 2026 21:11:04 +0000
Message-ID: <527757.rc3383873524@nixpkgs.nixlore.dev>
In-Reply-To: <527757.patch.f79a8a6daecb@nixpkgs.nixlore.dev>
References: <527757@nixpkgs.nixlore.dev> <527757.patch.f79a8a6daecb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527757#discussion_r3383873524
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/castsponsorskip.nix b/nixos/modules/services/misc/castsponsorskip.nix
> @@ -0,0 +1,62 @@
> [...]
> +        enable = true;
> +        description = "Skip YouTube ads and sponsorships on all local Google Cast devices";
> +        after = [ "network.target" ];
> +        wantedBy = [ "multi-user.target" ];
> +        serviceConfig = {
> +          DynamicUser = true;
> +          Restart = "always";
> +          ExecStart = "${cfg.package}/bin/castsponsorskip --config=${config}";

```suggestion
          ExecStart = lib.getExe cfg.package --config=${config}";
```
