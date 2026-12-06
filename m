From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: introduce accountKeyType option, change default keyType to ec384
Date: Sun, 06 Dec 2026 23:47:25 +0000
Message-ID: <597441.rc4819514203@nixpkgs.nixlore.dev>
In-Reply-To: <597441.rc4818664064@nixpkgs.nixlore.dev>
References: <597441@nixpkgs.nixlore.dev> <597441.rc4818664064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597441#discussion_r4819514203
X-GitHub-Login: mweinelt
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

A UMask only applies to newly created files.
