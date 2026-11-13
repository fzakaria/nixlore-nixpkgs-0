From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: Update forced renewal documentation
Date: Fri, 13 Nov 2026 22:49:33 +0000
Message-ID: <587855.rc4569556603@nixpkgs.nixlore.dev>
In-Reply-To: <587855.patch.a27e2a83db03@nixpkgs.nixlore.dev>
References: <587855@nixpkgs.nixlore.dev> <587855.patch.a27e2a83db03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587855#discussion_r4569556603
X-GitHub-Login: haylinmoore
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

I think this clean will have unintended consequences. It's going to delete the "acme/.lego/accounts/${accountHash}" directory contents as it's listed in the StateDirectory for the service. This will cause people to lose their registration with the CA.

It makes the "This will remove all certificate files and the account data for the given domain, and then generate fresh ones." comment below deceiving since we reuse the same CA account between your domains when the email is the same. This might cause people with CAA records to not realize it's going to break their setup for unrelated domains.

At minimum we should probably update the comment to be clear this will effect the CA accounts for multiple of your domains, and as noted by [gmacon](https://github.com/gmacon) we should probably just design a better system for this at some point
