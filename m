From: "aMOPel" <aMOPel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] fetchDenoDeps: init
Date: Wed, 24 Dec 2025 12:18:25 +0000
Message-ID: <453904.rc2645576097@nixpkgs.nixlore.dev>
In-Reply-To: <453904.rc2644552322@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev> <453904.rc2644552322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904#discussion_r2645576097
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/deno/fetch-deno-deps/default.nix b/pkgs/build-support/deno/fetch-deno-deps/default.nix
> @@ -0,0 +1,266 @@
> [...]
> +        argsForFodInvalidation: pname: version:
> +        "${builtins.hashString "sha1" (builtins.toJSON argsForFodInvalidation)}-${pname}-${version}",
> +      # invalidate fod, if any of these derivation args change, see `enableAutoFodInvalidation`
> +      argNamesForFodInvalidation ? [
> +        "src"
> +        "dontUnpack"
> +        "buildPhase"
> +        "nativeBuildInputs"

@hsjobeki what do you think about this?
