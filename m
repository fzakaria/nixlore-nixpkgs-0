From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/spire: add http_challenge attestation
Date: Sun, 03 May 2026 17:29:59 +0000
Message-ID: <516120.rc3178496170@nixpkgs.nixlore.dev>
In-Reply-To: <516120.patch.d070cc3062e6@nixpkgs.nixlore.dev>
References: <516120@nixpkgs.nixlore.dev> <516120.patch.d070cc3062e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516120#discussion_r3178496170
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/spire.nix b/nixos/tests/spire.nix
> @@ -141,22 +148,30 @@ in
> [...]
> +      };
> +
> +    httpChallengeAllowedAgent =
> +      { config, ... }:
> +      {
> +        imports = [ agent ];
> +        networking.domain = trustDomain;
> +        networking.firewall.allowedTCPPorts = [ 8080 ];

Q: Should I add the opening of the Firewall to the agent NixOS module?
