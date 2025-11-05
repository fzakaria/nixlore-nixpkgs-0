From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastddsgen: unpin gradle and openjdk
Date: Wed, 05 Nov 2025 08:44:19 +0000
Message-ID: <458546.rc2493527836@nixpkgs.nixlore.dev>
In-Reply-To: <458546.rc2493263423@nixpkgs.nixlore.dev>
References: <458546@nixpkgs.nixlore.dev> <458546.rc2493263423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458546#discussion_r2493527836
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastddsgen/package.nix b/pkgs/by-name/fa/fastddsgen/package.nix
> @@ -3,36 +3,59 @@
> [...]
> +    })
> +
> +    # Note: PR is not yet merged
> +    (fetchpatch2 {
> +      url = "https://github.com/eProsima/Fast-DDS-Gen/pull/493.diff";
> +      includes = [ "build.gradle" ];
> +      # TODO remove when upstream rebased the PR
> +      decode = "sed 's/4\\.1\\.0/${finalAttrs.version}/g'";

Thanks for making me aware of `substituteStream`. It seems to work a little different than you put there, but I got it to work with `decode = "(local content; consumeEntire content; substituteStream content 'stream patch' --replace-fail idlparser-4.1.0 idlparser-${finalAttrs.version})";`.

We could also drop the patch entirely and stick to the old junit. I'm undecided what to do.
