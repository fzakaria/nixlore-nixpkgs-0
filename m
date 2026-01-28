From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustPlatform.cargoAuditHook: init, run by default
Date: Wed, 28 Jan 2026 15:42:47 +0000
Message-ID: <458881.rc2737261115@nixpkgs.nixlore.dev>
In-Reply-To: <458881.rc2702613613@nixpkgs.nixlore.dev>
References: <458881@nixpkgs.nixlore.dev> <458881.rc2702613613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458881#discussion_r2737261115
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/hooks/cargo-audit-hook.sh b/pkgs/build-support/rust/hooks/cargo-audit-hook.sh
> @@ -0,0 +1,53 @@
> [...]
> +    local -a dirsArray
> +    if [ -n "$__structuredAttrs" ]; then
> +      dirsArray=("${!outputs[*]}")
> +    else
> +      concatTo dirsArray "$(getAllOutputNames)"
> +    fi
> +
> +    # Even though we ignore yanked, it still complains, so we must redirect stderr

I have an issue opened about it
https://github.com/rustsec/rustsec/issues/1453
