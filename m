From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] home-assistant: 2026.10.2 -> 2026.10.3
Date: Fri, 23 Oct 2026 23:45:04 +0000
Message-ID: <578029.rc4365130270@nixpkgs.nixlore.dev>
In-Reply-To: <578029.patch.d27bf8b0601f@nixpkgs.nixlore.dev>
References: <578029@nixpkgs.nixlore.dev> <578029.patch.d27bf8b0601f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578029#discussion_r4365130270
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/peblar/default.nix b/pkgs/development/python-modules/peblar/default.nix
> @@ -35,6 +36,10 @@ buildPythonPackage rec {
>      # Upstream doesn't set a version for GitHub releases
>      substituteInPlace pyproject.toml \
>        --replace-fail 'version = "0.0.0"' 'version = "${version}"'
> +
> +    # internal representation changed in click
> +    substituteInPlace tests/cli/test_cli.py \
> +      --replace-fail "assert isinstance(group, click.Group)" ""

@SuperSandro2000 This should be fixed upstream instead. See https://github.com/frenck/python-fumis/issues/807.
