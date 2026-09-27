From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildstream-plugins: Use `finalAttrs` pattern, fix `meta.changelog`
Date: Sun, 27 Sep 2026 21:54:19 +0000
Message-ID: <510073.rc4117129916@nixpkgs.nixlore.dev>
In-Reply-To: <510073.patch.06feda856c19@nixpkgs.nixlore.dev>
References: <510073@nixpkgs.nixlore.dev> <510073.patch.06feda856c19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510073#discussion_r4117129916
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/buildstream-plugins/default.nix b/pkgs/development/python-modules/buildstream-plugins/default.nix
> @@ -24,9 +30,73 @@ buildPythonPackage rec {
> [...]
> +  # cause infinite recursion between the two packages.
> +  #
> +  # `buildstream` is a top-level (non-python-scoped) package built against
> +  # the default interpreter, so it must be rebuilt against `python.pkgs`
> +  # here to stay import-compatible when this is built for another
> +  # interpreter, e.g. `python313Packages.buildstream-plugins`.
> +  nativeCheckInputs = [
> +    (buildstream.override {

I still think this is a mistake: buildstream is still in its own build closure which is super weird.

Are you able to instead convert the check phase into a separate derivation in `passthru.tests`? That way `nix-build -A buildstream-plugins` doesn't build `buildstream` for this.
