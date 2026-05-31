From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs-lib/formats: Use .attrs.json where possible
Date: Sun, 31 May 2026 07:57:24 +0000
Message-ID: <524404.rc3329893195@nixpkgs.nixlore.dev>
In-Reply-To: <524404.patch.691dc02df011@nixpkgs.nixlore.dev>
References: <524404@nixpkgs.nixlore.dev> <524404.patch.691dc02df011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524404#discussion_r3329893195
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -471,14 +465,12 @@ optionalAttrs allowAliases aliases
> [...]
>                preferLocalBuild = true;
>                __structuredAttrs = true;
>              }
>              ''
> -              valuePath="$TMPDIR/value"
> -              printf "%s" "$value" > "$valuePath"
> -              json2toml "$valuePath" "$out"
> +              json2toml --unwrap value "$NIX_ATTRS_JSON_FILE" "$out"

Due to #513796 we will need to implement an `--unwrap` equivalent in `json2x`:
[pkgs/pkgs-lib/formats/json2x/src/main.rs](https://github.com/NixOS/nixpkgs/blob/c4c771718410c1449becf7d62b9442bd2e0951a0/pkgs/pkgs-lib/formats/json2x/src/main.rs)

If that's out of scope for this PR, we can postpone the TOML changes or replace them with `jq .value "$NIX_ATTRS_JSON_FILE" > "$valuePath"` for now.
