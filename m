From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: introduce accountKeyType option, change default keyType to ec384
Date: Mon, 07 Dec 2026 13:00:27 +0000
Message-ID: <597441.rc4825667900@nixpkgs.nixlore.dev>
In-Reply-To: <597441.rc4818664064@nixpkgs.nixlore.dev>
References: <597441@nixpkgs.nixlore.dev> <597441.rc4818664064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597441#discussion_r4825667900
X-GitHub-Login: Ma27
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

Wait does lego widen permissions? :/  

Because the `chmod` was taken from the other unit that was doing the account creation before, so there shouldn't be a state with existing files and too open permissions otherwise, no?
