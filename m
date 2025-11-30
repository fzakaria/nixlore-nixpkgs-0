From: "clarkadamp" <clarkadamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/sqm: Add smart queue management scripts
Date: Sun, 30 Nov 2025 22:33:13 +0000
Message-ID: <438127.rc2575046188@nixpkgs.nixlore.dev>
In-Reply-To: <438127.rc2404477151@nixpkgs.nixlore.dev>
References: <438127@nixpkgs.nixlore.dev> <438127.rc2404477151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438127#discussion_r2575046188
X-GitHub-Login: clarkadamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sqm.nix b/nixos/modules/services/networking/sqm.nix
> @@ -0,0 +1,213 @@
> [...]
> +            };
> +            wantedBy = targets;
> +            wants = targets;
> +          };
> +        };
> +    in
> +    mkIf cfg.enable {
> +      assertions = mkMerge (map mkAssertions (attrNames cfg.interfaces));

no longer needed, all interfaces need a speed and script setting, as intended by upstream.
