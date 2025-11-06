From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastddsgen: unpin gradle and openjdk
Date: Thu, 06 Nov 2025 05:58:32 +0000
Message-ID: <458546.rc2497587915@nixpkgs.nixlore.dev>
In-Reply-To: <458546.rc2493263423@nixpkgs.nixlore.dev>
References: <458546@nixpkgs.nixlore.dev> <458546.rc2493263423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458546#discussion_r2497587915
X-GitHub-Login: wentasah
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

Hmm, that's not that nice as a short `sed`. If the patch is not strictly needed, I tend to drop it. AFICS it would be needed for running tests, but it seems we don't run the test. Maybe we should, but that's perhaps for another PR.
