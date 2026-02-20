From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elastic-agent
Date: Fri, 20 Feb 2026 00:50:46 +0000
Message-ID: <488750.rc2830848183@nixpkgs.nixlore.dev>
In-Reply-To: <488750.patch.864d2772e7cf@nixpkgs.nixlore.dev>
References: <488750@nixpkgs.nixlore.dev> <488750.patch.864d2772e7cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488750#discussion_r2830848183
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/elastic-agent.nix b/nixos/modules/services/monitoring/elastic-agent.nix
> @@ -0,0 +1,153 @@
> [...]
> +    assertions = [
> +      {
> +        assertion = !(cfg.fleetServer.enable && cfg.enrollInFleet.enable);
> +        message = "elastic-agent: fleetServer.enable and enrollInFleet.enable cannot both be true, change fleetServer.enable or enrollInFleet.enable to false";
> +      }
> +      {
> +        assertion = cfg.enrollInFleet.enable || cfg.fleetServer.enable;
> +        message = "elastic-agent: either enrollInFleet.enable or fleetServer.enable must be true";

```suggestion
        message = "elastic-agent: either services.elastic-agent.enrollInFleet or services.elastic-agent.fleetServer must be enabled";
```
