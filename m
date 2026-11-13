From: "gmacon" <gmacon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: Update forced renewal documentation
Date: Fri, 13 Nov 2026 22:08:23 +0000
Message-ID: <587855.rc4569207322@nixpkgs.nixlore.dev>
In-Reply-To: <587855.patch.a27e2a83db03@nixpkgs.nixlore.dev>
References: <587855@nixpkgs.nixlore.dev> <587855.patch.a27e2a83db03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587855#discussion_r4569207322
X-GitHub-Login: gmacon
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

With the intended flow being to clear state for `acme-order-renew-${domain}.service`, I don't think the explicit stop is necessary because this service doesn't have `RemainAfterExit=yes` set.
