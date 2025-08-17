From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collectl: init at 4.3.20.1
Date: Sun, 17 Aug 2025 03:39:19 +0000
Message-ID: <433364.rc2280707693@nixpkgs.nixlore.dev>
In-Reply-To: <433364.patch.3f4a4648bd10@nixpkgs.nixlore.dev>
References: <433364@nixpkgs.nixlore.dev> <433364.patch.3f4a4648bd10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433364#discussion_r2280707693
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/collectl/test.nix b/pkgs/by-name/co/collectl/test.nix
> @@ -0,0 +1,44 @@
> [...]
> +    timeout 5s ${collectl}/bin/collectl --config ${collectl}/etc/collectl.conf -c1 >/dev/null || true
> +
> +    # Test custom config file path override
> +    custom_config_path=$(mktemp)
> +    cp ${collectl}/etc/collectl.conf "$custom_config_path"
> +
> +    # Test that collectl uses the custom config file path
> +    config_output=$(timeout 5s ${collectl}/bin/collectl --config "$custom_config_path" -c1 -d1 2>&1 | grep -i "Config File Search Path:" | head -1)

Ditto.
