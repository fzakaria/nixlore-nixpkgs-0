From: "RichardJActon" <RichardJActon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] globus-cli: init at 3.36.0
Date: Fri, 05 Sep 2025 09:16:53 +0000
Message-ID: <440141.rc2324559303@nixpkgs.nixlore.dev>
In-Reply-To: <440141.rc2323089496@nixpkgs.nixlore.dev>
References: <440141@nixpkgs.nixlore.dev> <440141.rc2323089496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440141#discussion_r2324559303
X-GitHub-Login: RichardJActon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/globus-cli/package.nix b/pkgs/by-name/gl/globus-cli/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +  build-system = with python3Packages; [
> +    setuptools
> +    requests
> +    responses
> +    click
> +    jmespath
> +    ruamel-yaml

`ruamel-yaml` does appear to be needed here for this to build, the others do not appear to be, I should have gone back and checked which one solved the issue I had with the build.

There is no explicit optional-depenedencies, or extra-requires in the project.toml for this package. Is there a context in nixpkgs where optional-dependencies should be used when there is not a `pip install pkg[extra]` style way of installing the package to specify optional features? The manual only seemed to me to be addressing this kind of case.
