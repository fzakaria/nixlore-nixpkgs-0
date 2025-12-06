From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add security.run0 module
Date: Sat, 06 Dec 2025 18:15:48 +0000
Message-ID: <468166.rc2595229530@nixpkgs.nixlore.dev>
In-Reply-To: <468166.rc2594489232@nixpkgs.nixlore.dev>
References: <468166@nixpkgs.nixlore.dev> <468166.rc2594489232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468166#discussion_r2595229530
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/run0.nix b/nixos/modules/security/run0.nix
> @@ -0,0 +1,46 @@
> [...]
> +      default = true;
> +      description = ''
> +        Whether users of the `wheel` group must
> +        provide a password to run commands as super user via {command}`run0`.
> +      '';
> +    };
> +
> +    enableSudoAlias = lib.mkEnableOption "make {command}`sudo` an alias to {command}`run0`.";

This "what is `sudo`?" discussion is interesting, but IMO is a reason for additional documentation, not a reason to block this PR.

By comparison, nixos supports `sudo-rs` which intentionally is not cli-compatible with sudo.ws: https://github.com/trifectatechfoundation/sudo-rs/issues/129.

(Meaning no disrespect to your efforts to provide a compatibility shim, @LordGrimmauld, I could see that as a cool additional option in this module in the future!)
