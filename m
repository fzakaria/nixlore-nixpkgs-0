From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/crowdsec: add hub.updateOnStart for hermetic deploys
Date: Thu, 12 Nov 2026 23:49:14 +0000
Message-ID: <586947.rc4557880755@nixpkgs.nixlore.dev>
In-Reply-To: <586947.patch.3526dd45df2d@nixpkgs.nixlore.dev>
References: <586947@nixpkgs.nixlore.dev> <586947.patch.3526dd45df2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586947#discussion_r4557880755
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec/default.nix b/nixos/modules/services/security/crowdsec/default.nix
> @@ -114,6 +114,18 @@ in
> [...]
> +            type = lib.types.bool;
> +            default = true;
> +            description = ''
> +              Whether to run `cscli hub update` in the setup step before the
> +              service starts. Set to `false` for hermetic or air-gapped
> +              deployments where the hub is unreachable: an unconditional
> +              update there fails the setup script and the service never
> +              starts. The daily `autoUpdateService` timer is unaffected.

I don't think it needs to add an example for which kind of deployments needs this value.

```suggestion
              Set to `false` if `cscli hub update` shouldn't be executed in the setup step before the service starts, otherwise `true`. `services.crowdsec.autoUpdateService` is unaffected by this option.
```
