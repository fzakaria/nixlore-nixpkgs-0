From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.{choreographer,kaleido,plotly}: updates
Date: Tue, 20 Oct 2026 05:29:49 +0000
Message-ID: <575385.rc4321761069@nixpkgs.nixlore.dev>
In-Reply-To: <575385.rc4309415918@nixpkgs.nixlore.dev>
References: <575385@nixpkgs.nixlore.dev> <575385.rc4309415918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575385#discussion_r4321761069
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

The main issue is we don't have *any* chromium packages on darwin, this is what blocked my attempt to move it to 1.x when I tried it myself (my previous attempt still has some useful things you might want to consider cherry-picking, such as a `passthru.tests` that generates a plot that can be compared to check for regressions with stuff like fonts). I wasn't really equipped to handle that, so it stalled.
