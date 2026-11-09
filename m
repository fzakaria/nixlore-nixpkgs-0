From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jellystat: init module
Date: Mon, 09 Nov 2026 13:49:27 +0000
Message-ID: <552946.rc4513430726@nixpkgs.nixlore.dev>
In-Reply-To: <552946.patch.03d7c60b5a14@nixpkgs.nixlore.dev>
References: <552946@nixpkgs.nixlore.dev> <552946.patch.03d7c60b5a14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552946#discussion_r4513430726
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jellystat.nix b/nixos/modules/services/misc/jellystat.nix
> @@ -0,0 +1,287 @@
> [...]
> +          cfg.dataDir
> +          "${cfg.dataDir}/backups"
> +          "${cfg.dataDir}/env"
> +        ]
> +        (_: {
> +          d = {
> +            inherit (cfg) user group;
> +            mode = "0750";

Can you check: I believe that if we set this to `”:0750”` it will only set the mode if the dir is being created, otherwise leaves the existing mode in place. This could conflict with a user’s pref where they use a group that they want to allow write which would be 770.
