From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Switch Prometheus to RFC42
Date: Thu, 10 Sep 2026 12:55:30 +0000
Message-ID: <471743.rc3979264583@nixpkgs.nixlore.dev>
In-Reply-To: <471743.rc3801533326@nixpkgs.nixlore.dev>
References: <471743@nixpkgs.nixlore.dev> <471743.rc3801533326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471743#discussion_r3979264583
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/default.nix b/nixos/modules/services/monitoring/prometheus/default.nix
> @@ -1806,79 +239,101 @@ in
> [...]
> -        Parameters of the endpoints to send samples to.
> -        See [the official documentation](https://prometheus.io/docs/prometheus/latest/configuration/configuration/#remote_write) for more information.
> -      '';
> -    };
> +      type = types.submodule {
> +        freeformType = yaml.type;
>  
> -    rules = mkOption {

I agree, that would be better.
I don't quite understand why this option was made a list: I get
> Multiple document yaml rules files are not supported, only the first document is processed

when I put multiple JSON strings in there for example and concatenating YAML strings would lead to duplicate keys.
Instead, we could make the type
`either (list of str) (submodule { freeformType = yaml.type; })`, the first option being for backwards compatibility and the second could be turned into a single rules file.
Though maybe I'm misunderstanding how this was supposed to work in the first place, please let me know.
