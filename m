From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tzdata: Use release timestamp for "now" tests
Date: Tue, 03 Nov 2026 08:06:29 +0000
Message-ID: <582265.c6598537001@nixpkgs.nixlore.dev>
In-Reply-To: <582265@nixpkgs.nixlore.dev>
References: <582265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582265#issuecomment-6598537001
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In contrast the following seems to work for me:
> 
> ```diff
> --- a/pkgs/by-name/tz/tzdata/package.nix
> +++ b/pkgs/by-name/tz/tzdata/package.nix
> @@ -117,0 +118,11 @@ stdenv.mkDerivation (finalAttrs: {
> +  preCheck = ''
> +    # Releases 2026e and 2026f fail if built on or after 2026-11-01
> +    # Mitigate this and potential future issues by testing with the release timestamp
> +    # See: https://lists.iana.org/hyperkitty/list/tz@iana.org/message/WCIAEEDCPA5HT3LLJK6YQ6FH7ND5ORIK/
> +    release_timestamp=$(awk '/^Release /{print $4, $5, $6; exit}' NEWS)
> +    release_time_t=$(date -d"$release_timestamp" +%s)
> +    checkFlagsArray+=(
> +      "CHECK_NOW_TIMESTAMP=$release_time_t"
> +    )
> +  '';
> +
> ```

@trofi i applied this and created a PR for it [here](https://github.com/NixOS/nixpkgs/pull/582577). included you in the `Co-authored-by` line, but let me know if you prefer otherwise.
