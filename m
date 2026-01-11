From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.smolagents: 1.21.3 -> 1.23.0; fix python3.14 build
Date: Sun, 11 Jan 2026 17:54:56 +0000
Message-ID: <477978.rc2679982410@nixpkgs.nixlore.dev>
In-Reply-To: <477978.rc2679368556@nixpkgs.nixlore.dev>
References: <477978@nixpkgs.nixlore.dev> <477978.rc2679368556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477978#discussion_r2679982410
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/smolagents/default.nix b/pkgs/development/python-modules/smolagents/default.nix
> @@ -126,6 +127,7 @@ buildPythonPackage (finalAttrs: {
>    nativeCheckInputs = [
>      ipython
>      pytest-datadir
> +    pytest-timeout

The way their tests are written is that any of them could hang if the timeout isn't enforced. They all have `@pytest.mark.timeout`. So I can't just disable a single test but have to add the `pytest-timeout`. I've only seen this be an issue on Darwin.
