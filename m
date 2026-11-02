From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] contract: fileSecrets
Date: Mon, 02 Nov 2026 22:48:12 +0000
Message-ID: <569488.rc4448712436@nixpkgs.nixlore.dev>
In-Reply-To: <569488.rc4391851171@nixpkgs.nixlore.dev>
References: <569488@nixpkgs.nixlore.dev> <569488.rc4391851171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569488#discussion_r4448712436
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/contracts/definitions/file-secrets.nix b/lib/contracts/definitions/file-secrets.nix
> @@ -0,0 +1,83 @@
> [...]
> +  #       options.owner = mkOption { default = cfg.user; };
> +  #     };
> +  #   };
> +  # }
> +  # ```
> +  interface = {
> +    _file = ./file-secrets.nix;
> +    options = {

this yields infinite recursions, and is what tripped up initial contracts PRs (trying to offer an implementation based on module system, as opposed to SelfHostBlocks' function-based approach). what is possible instead is to expose request fields into the actual response - but that would seem more of a potential follow-up.

... as an alternate idea, i also tried [making the response a scalar](https://github.com/NixOS/nixpkgs/commit/37bc0f94828a573f0306fb39b50759da580875d1). can't say i liked that better, mostly making things less flexible.
