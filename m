From: "Filippo-Galli" <Filippo-Galli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pyro-ppl: 1.9.1 -> 1.9.2
Date: Wed, 07 Oct 2026 15:06:04 +0000
Message-ID: <570459.rc4208591170@nixpkgs.nixlore.dev>
In-Reply-To: <570459.rc4208332986@nixpkgs.nixlore.dev>
References: <570459@nixpkgs.nixlore.dev> <570459.rc4208332986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570459#discussion_r4208591170
X-GitHub-Login: Filippo-Galli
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

Hi, I run tests but as I remembered it is necessary. Without it some tests fails
