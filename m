From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: introduce accountKeyType option, change default keyType to ec384
Date: Mon, 07 Dec 2026 22:56:17 +0000
Message-ID: <597441.rc4833281395@nixpkgs.nixlore.dev>
In-Reply-To: <597441.rc4818664064@nixpkgs.nixlore.dev>
References: <597441@nixpkgs.nixlore.dev> <597441.rc4818664064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597441#discussion_r4833281395
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -1283,55 +1299,73 @@ in
> [...]
> +                if [ -n "$(find accounts -path '*/keys/*.key' -print -quit)" ]; then
> +                  printf 'Y\n' | lego migrate --account-only --path .
> +                fi
> +                if lego accounts list --path . | grep -qF "No accounts were found"; then
> +                  lego accounts register ${opts}
> +                fi
> +                # Ensure safer permissions on the account directory.
> +                chmod -R u=rwX,g=,o= accounts/.

There could have been be in the past, before we had this extra logic around account segregation and before that chmod was introduced. We probably could just set the UMask but I'd want to see that asserted/tested properly and a separate PR for the sake of the historical record of the change's reasoning. Bundling little things into larger changes is how we lose track of the "why" in the acme module.
