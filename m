From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.{choreographer,kaleido,plotly}: updates
Date: Tue, 10 Nov 2026 18:56:54 +0000
Message-ID: <575385.rc4529171167@nixpkgs.nixlore.dev>
In-Reply-To: <575385.rc4309415918@nixpkgs.nixlore.dev>
References: <575385@nixpkgs.nixlore.dev> <575385.rc4309415918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575385#discussion_r4529171167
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

It looks like `playwright-driver.components.chromium-headless-shell` has a chromium we might be able to use for `aarch64-darwin` at `$out/chrome-headless-shell-mac-arm64/chrome-headless-shell`
