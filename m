From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] python3: 3.13 -> 3.14
Date: Mon, 18 May 2026 22:24:06 +0000
Message-ID: <521373.rc3262547436@nixpkgs.nixlore.dev>
In-Reply-To: <521373.rc3260389164@nixpkgs.nixlore.dev>
References: <521373@nixpkgs.nixlore.dev> <521373.rc3260389164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521373#discussion_r3262547436
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydantic/default.nix b/pkgs/development/python-modules/pydantic/default.nix
> @@ -68,15 +62,19 @@ buildPythonPackage rec {
>    nativeCheckInputs = [
>      cloudpickle
>      dirty-equals
> +    hypothesis
> +    (inline-snapshot.overridePythonAttrs { doCheck = false; })

That would be strictly worse. Overriding `doCheck` has limited implications, since it always exists in the builder and is not a complicated expression that varies.
