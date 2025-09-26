From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-storagebox-exporter: Init at 0-unstable-2025-07-28
Date: Fri, 26 Sep 2025 17:30:37 +0000
Message-ID: <446387.rc2383025028@nixpkgs.nixlore.dev>
In-Reply-To: <446387.rc2382868438@nixpkgs.nixlore.dev>
References: <446387@nixpkgs.nixlore.dev> <446387.rc2382868438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446387#discussion_r2383025028
X-GitHub-Login: Erethon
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

Nice catch, resolved!
