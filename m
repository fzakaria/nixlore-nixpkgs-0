From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] models-dev,opencode: generate JSON schema of model ids patch opencode schema to point to local version
Date: Wed, 05 Aug 2026 14:32:13 +0000
Message-ID: <549513.rc3721433480@nixpkgs.nixlore.dev>
In-Reply-To: <549513.patch.d0dededc08d4@nixpkgs.nixlore.dev>
References: <549513@nixpkgs.nixlore.dev> <549513.patch.d0dededc08d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549513#discussion_r3721433480
X-GitHub-Login: khaneliman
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

This embeds the models-dev store path into `$out/share/config.json`, which pulls all of models-dev (250 MiB) into opencode's runtime closure. Today opencode's runtime references are only glibc + ripgrep, since `MODELS_DEV_API_JSON` is embedded at build time and the path is dropped. Built this branch to confirm: closure goes from 236 MiB to 486 MiB.

Copying the schema (254 KB) into opencode's own output avoids the closure edge entirely:

```suggestion
    substituteInPlace config.json \
      --replace-fail "https://models.dev/model-schema.json" \
                     "$out/share/model-schema.json"
```

plus in `installPhase`:

```nix
install -Dm644 ${models-dev.jsonschema} $out/share/model-schema.json
```

(`models-dev.jsonschema` works directly, no need for `.passthru.`.)

Verified locally: with this change the build succeeds, models-dev is no longer in the runtime closure, the schema file is installed, and `config.json` references `$out/share/model-schema.json#/$defs/Model`.

One more thing worth double-checking: a bare `/nix/store/...` path as a `$ref` is spec-wise resolved against the schema's base URI (so a strict resolver would produce `https://models.dev/nix/store/...`). Most editors accept plain absolute paths leniently, but a `file://` prefix would be the spec-correct form if any of your tooling is strict about it.
