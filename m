From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl: enable strictDeps, rework mirrorsFile
Date: Tue, 08 Sep 2026 19:51:58 +0000
Message-ID: <552662.rc3961678636@nixpkgs.nixlore.dev>
In-Reply-To: <552662.rc3940323148@nixpkgs.nixlore.dev>
References: <552662@nixpkgs.nixlore.dev> <552662.rc3940323148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552662#discussion_r3961678636
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/builder.sh b/pkgs/build-support/fetchurl/builder.sh
> @@ -125,34 +129,61 @@ tryHashedMirrors() {
> [...]
> +
> +        # Allow command-line override by setting NIX_MIRRORS_$site.
> +        # This is a string we should split, not an array,
> +        # so we don't need arrName here.
> +        varName="NIX_MIRRORS_${site}"
> +        if test -n "${!varName}"; then
> +            IFS=' ' read -r -a mirrorUrls <<< "${!varName}"
> +        fi

Accepting `NIX_MIRRORS-${site}` seem like an increased attack surface.
Still, this change mitigates the more severe arbitrary-input-as-mirror-site attack surface, and there should be a net gain in terms of security.

I'll merge this PR on the following Sunday.
