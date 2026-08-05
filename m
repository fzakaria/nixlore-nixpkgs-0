From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] models-dev,opencode: generate JSON schema of model ids patch opencode schema to point to local version
Date: Wed, 05 Aug 2026 15:52:44 +0000
Message-ID: <549513.rc3722033408@nixpkgs.nixlore.dev>
In-Reply-To: <549513.rc3721433480@nixpkgs.nixlore.dev>
References: <549513@nixpkgs.nixlore.dev> <549513.rc3721433480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549513#discussion_r3722033408
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -119,6 +119,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      cd ./packages/opencode
>      bun --bun ./script/build.ts --single --skip-install
>      bun --bun ./script/schema.ts config.json tui.json
> +    substituteInPlace config.json \
> +      --replace-fail "https://models.dev/model-schema.json" \
> +                     "${models-dev.passthru.jsonschema}"

thanks for pointing that out. i wasn't aware of the runtime impact.
