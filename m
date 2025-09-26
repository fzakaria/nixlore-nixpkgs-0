From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-storagebox-exporter: Init at 0-unstable-2025-07-28
Date: Fri, 26 Sep 2025 16:17:54 +0000
Message-ID: <446387.rc2382868438@nixpkgs.nixlore.dev>
In-Reply-To: <446387.patch.377847e3c8e2@nixpkgs.nixlore.dev>
References: <446387@nixpkgs.nixlore.dev> <446387.patch.377847e3c8e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446387#discussion_r2382868438
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/storagebox.nix b/nixos/modules/services/monitoring/prometheus/exporters/storagebox.nix
> @@ -0,0 +1,47 @@
> [...]
> +    };
> +
> +  };
> +  serviceOpts = {
> +    after = [ "network.target" ];
> +    wantedBy = [ "multi-user.target" ];
> +    script = ''
> +      export HETZNER_TOKEN=$(cat "''${CREDENTIALS_DIRECTORY}/token")

nit: you can avoid a subprocess invocation:
```
export HETZNER_TOKEN=$(< "''${CREDENTIALS_DIRECTORY}/token")
```
