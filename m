From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curlMinimal: disable some optional dependencies
Date: Wed, 02 Sep 2026 18:53:48 +0000
Message-ID: <553976.rc3917568518@nixpkgs.nixlore.dev>
In-Reply-To: <553976.rc3908465905@nixpkgs.nixlore.dev>
References: <553976@nixpkgs.nixlore.dev> <553976.rc3908465905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553976#discussion_r3917568518
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/curl/package.nix b/pkgs/by-name/cu/curl/package.nix
> @@ -3,13 +3,19 @@
> [...]
>      brotliSupport = true;
>      http3Support = true;
>      idnSupport = true;
>      pslSupport = true;
> +    scpSupport = !stdenv.hostPlatform.isSunOS && !stdenv.hostPlatform.isCygwin;
>      zstdSupport = true;
> +
> +    gssSupport = !(curlMinimal.override { gssSupport = true; }).meta.broken;

Sorry. It seems like my previous review was a little ambiguous. What I meant was merely telling the reader to check comments in `curlMinimal` at its `meta.broken` attribute. So feel free to revert this to the previous value here and add a comment to check the other place for an explanation. We can take a look at improving this in your other PR.
