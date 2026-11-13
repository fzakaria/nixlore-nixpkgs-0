From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: Update forced renewal documentation
Date: Fri, 13 Nov 2026 22:12:54 +0000
Message-ID: <587855.rc4569248684@nixpkgs.nixlore.dev>
In-Reply-To: <587855.rc4569207322@nixpkgs.nixlore.dev>
References: <587855@nixpkgs.nixlore.dev> <587855.rc4569207322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587855#discussion_r4569248684
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.md b/nixos/modules/security/acme/default.md
> @@ -347,15 +347,21 @@ can be applied to any service.
> [...]
> +Should you encounter an issue with your certificate or account, or need
> +to regenerate a particular certificate in a hurry, there is now a convenient
> +mechanism for doing so:
> +
> +```sh
> +# The service must be stopped to be cleaned.
> +systemctl stop acme-order-renew-example.com.service
> +systemctl clean --what=state acme-order-renew-example.com.service

It is necessary because it tries to restart itself after failing, and systemd requires the unit to not be in the activating state before it can clear the state.
