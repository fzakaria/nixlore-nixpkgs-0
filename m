From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.{protoletariat,kicad-python}: fix build
Date: Mon, 09 Mar 2026 15:04:35 +0000
Message-ID: <498079.rc2906032597@nixpkgs.nixlore.dev>
In-Reply-To: <498079.rc2906020551@nixpkgs.nixlore.dev>
References: <498079@nixpkgs.nixlore.dev> <498079.rc2906020551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498079#discussion_r2906032597
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kicad-python/default.nix b/pkgs/development/python-modules/kicad-python/default.nix
> @@ -34,13 +34,13 @@ buildPythonPackage (finalAttrs: {
>    dependencies = [
>      protobuf
>      pynng
> -    mypy-protobuf
> +    mypy-protobuf_3_6

According to https://gitlab.com/kicad/code/kicad-python/-/blob/0.5.0/pyproject.toml?ref_type=tags the package isn't needed at runtime though, so you can simply remove it from `dependencies`.
