From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode, opencode-desktop: 1.19.0 -> 2.0.32
Date: Mon, 12 Oct 2026 09:43:01 +0000
Message-ID: <569770.rc4246612519@nixpkgs.nixlore.dev>
In-Reply-To: <569770.r5488519608@nixpkgs.nixlore.dev>
References: <569770@nixpkgs.nixlore.dev> <569770.r5488519608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569770#discussion_r4246612519
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode2/package.nix b/pkgs/by-name/op/opencode2/package.nix
> @@ -0,0 +1,239 @@
> [...]
> +  ];
> +  versionCheckProgramArg = "--version";
> +
> +  passthru = {
> +    jsonschema = {
> +      cli = "${finalAttrs.finalPackage}/share/cli.json";
> +      config = "${finalAttrs.finalPackage}/share/cli.json";
> +    };

There should be three types of schema files that are exported:
- `config.json`: Schema for `opencode.json` (https://opencode.ai/v2/docs/config/)
- `cli.json`: Schema for `cli.json` (https://opencode.ai/v2/docs/cli/config/#configuration-file)
- `theme.json`: Schema for themes (https://opencode.ai/v2/docs/cli/theme/#structure) (location: https://github.com/anomalyco/opencode/blob/v2.0.27/packages/web/public/theme.json)

The other two are generated. Though, I'm not sure where since the new `schema.ts` script now only takes one argument.
