From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] bats.libraries: run tests, update bats-detik
Date: Fri, 18 Sep 2026 20:28:01 +0000
Message-ID: <564706.rc4050449031@nixpkgs.nixlore.dev>
In-Reply-To: <564706.patch.7ae571586284@nixpkgs.nixlore.dev>
References: <564706@nixpkgs.nixlore.dev> <564706.patch.7ae571586284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564706#discussion_r4050449031
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bats/package.nix b/pkgs/by-name/ba/bats/package.nix
> @@ -156,50 +160,78 @@ resholve.mkDerivation (finalAttrs: {
> [...]
> +      src = library.src;
> +      patches = library.patches;
> +
> +      dontBuild = true;
> +      doCheck = true;
> +
> +      nativeCheckInputs = [
> +        batsWithLibraries

This is using batsWithLibraries because a few of the libraries inter-depend on bats-support. Could technically just use a bats with that, here, but we already declare one with the whole set for the basic library usability smoke test.
