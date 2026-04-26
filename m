From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/logrotate: Copy configFile to /etc, remove option
Date: Sun, 26 Apr 2026 14:23:23 +0000
Message-ID: <512581.rc3143617987@nixpkgs.nixlore.dev>
In-Reply-To: <512581.patch.7271b8c9577a@nixpkgs.nixlore.dev>
References: <512581@nixpkgs.nixlore.dev> <512581.patch.7271b8c9577a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512581#discussion_r3143617987
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/logrotate.nix b/nixos/modules/services/logging/logrotate.nix
> @@ -306,6 +285,18 @@ in
> [...]
> +    # logrotate config has an include directive. As such, always generate the built-in config
> +    # in case it is useful to the user.
> +    # Users could choose to disable it with environment.etc."logrotate.conf".enable = false;
> +    environment.etc."logrotate.conf" = {
> +      source = configFile;
> +      # logrotate mandates that its config is always owned by root.
> +      # Copy into /etc to avoid user namespacing issues.
> +      mode = "0600";

Are regular users prohibited from reading the file?
