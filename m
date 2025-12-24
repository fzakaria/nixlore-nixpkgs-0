From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] fetchDenoDeps: init
Date: Wed, 24 Dec 2025 01:22:08 +0000
Message-ID: <453904.rc2644552322@nixpkgs.nixlore.dev>
In-Reply-To: <453904.patch.c9801acc8c4f@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev> <453904.patch.c9801acc8c4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904#discussion_r2644552322
X-GitHub-Login: SuperSandro2000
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

I did not read the typescript or rust code (I don't understand much of it) but the FOD cannot change if any entry of nativeBuildInputs has an update.
