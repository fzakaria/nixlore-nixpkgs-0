From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/beszel.agent: fix GPU monitoring, expose SKIP_GPU and GPU_COLLECTOR
Date: Sun, 20 Sep 2026 18:17:37 +0000
Message-ID: <508090.rc4057683465@nixpkgs.nixlore.dev>
In-Reply-To: <508090.rc3824413894@nixpkgs.nixlore.dev>
References: <508090@nixpkgs.nixlore.dev> <508090.rc3824413894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508090#discussion_r4057683465
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/beszel-agent.nix b/nixos/modules/services/monitoring/beszel-agent.nix
> @@ -125,78 +163,95 @@ in
> [...]
> -      serviceConfig = {
> -        ExecStart = ''
> -          ${cfg.package}/bin/beszel-agent
> -        '';
> +      serviceConfig =
> +        let
> +          needsIntelPmu =
> +            !cfg.environment.SKIP_GPU && builtins.elem "intel_gpu_top" cfg.environment.GPU_COLLECTOR;

Done... Also rebased it!
