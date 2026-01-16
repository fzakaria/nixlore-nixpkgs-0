From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Fri, 16 Jan 2026 15:25:33 +0000
Message-ID: <446307.rc2698947578@nixpkgs.nixlore.dev>
In-Reply-To: <446307.rc2698874660@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.rc2698874660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2698947578
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -489,474 +445,432 @@ in
> [...]
> +              RestrictAddressFamilies = [
> +                " " # This is needed to clear the RestrictAddressFamilies existing definitions
> +                "AF_UNIX"
> +                "AF_INET"
> +                "AF_INET6"
> +              ];
> +
> +              StateDirectory = "crowdsec crowdsec/hub";

Because otherwise  `/var/lib/crowdsec/hub` won't be created and `crowdsec` will fail because it doesn't create the directory itself.
