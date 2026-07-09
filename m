From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python314Packages.paste: clean up dependencies, add patch to replace pkg_resources; python314Packages.pyld: 1.0.5 -> 2.0.4; mediagoblin: migrate to pyproject = true, fix dependencies
Date: Thu, 09 Jul 2026 23:57:54 +0000
Message-ID: <538703.rc3555534626@nixpkgs.nixlore.dev>
In-Reply-To: <538703.patch.5141f31137f8@nixpkgs.nixlore.dev>
References: <538703@nixpkgs.nixlore.dev> <538703.patch.5141f31137f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538703#discussion_r3555534626
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyld/default.nix b/pkgs/development/python-modules/pyld/default.nix
> @@ -1,57 +1,72 @@
> [...]
> -  # Unfortunately PyLD does not pass all testcases in the JSON-LD corpus. We
> -  # check for at least a minimum amount of successful tests so we know it's not
> -  # getting worse, at least.
>    checkPhase = ''
> -    ok_min=401
> +    runHook preCheck
> +
> +    cp -r --no-preserve=all ${json-ld}/tests json-ld-tests

`ln` doesn't work?
