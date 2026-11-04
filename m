From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.{choreographer,kaleido,plotly}: updates
Date: Wed, 04 Nov 2026 03:19:54 +0000
Message-ID: <575385.rc4463183793@nixpkgs.nixlore.dev>
In-Reply-To: <575385.rc4309415918@nixpkgs.nixlore.dev>
References: <575385@nixpkgs.nixlore.dev> <575385.rc4309415918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575385#discussion_r4463183793
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kaleido/default.nix b/pkgs/development/python-modules/kaleido/default.nix
> @@ -1,104 +1,129 @@
> [...]
> +      --replace-fail 'dynamic = ["version"]' "version = \"${finalAttrs.version}\""
> +  '';
> +
> +  build-system = [ setuptools_80 ]; # requires `packaging`
> +
> +  dependencies = [
> +    choreographer
> +    chromium

This is fine as a stop-gap but since the binaries are large, I'd really like to see if we can't get upstream to use something smaller like CEF (not that I *like* CEF but it's better than... this stuff). If you do go that approach, please add a comment to flag it as a temporary solution and point it at this discussion.
