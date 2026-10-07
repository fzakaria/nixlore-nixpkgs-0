From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pyro-ppl: 1.9.1 -> 1.9.2
Date: Wed, 07 Oct 2026 14:44:52 +0000
Message-ID: <570459.rc4208332986@nixpkgs.nixlore.dev>
In-Reply-To: <570459.patch.fa04572db54e@nixpkgs.nixlore.dev>
References: <570459@nixpkgs.nixlore.dev> <570459.patch.fa04572db54e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570459#discussion_r4208332986
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyro-ppl/default.nix b/pkgs/development/python-modules/pyro-ppl/default.nix
> @@ -55,29 +58,46 @@ buildPythonPackage rec {
> [...]
> +  preCheck = ''
> +    export TORCH_EXTENSIONS_DIR=$(mktemp -d)
> +  '';
> +
> +  # Packages for tests
> +  nativeCheckInputs = [
> +    graphviz
> +    ninja

Very surprised `ninja` is a test dependency.
