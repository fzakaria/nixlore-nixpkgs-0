From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: switch builder to use extendMkDerivation pattern
Date: Sat, 10 Jan 2026 14:40:17 +0000
Message-ID: <478575.rc2678720632@nixpkgs.nixlore.dev>
In-Reply-To: <478575.patch.f55d624a637f@nixpkgs.nixlore.dev>
References: <478575@nixpkgs.nixlore.dev> <478575.patch.f55d624a637f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478575#discussion_r2678720632
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/builder/default.nix b/pkgs/applications/editors/jetbrains/builder/default.nix
> @@ -6,82 +6,63 @@
> [...]
> -  meta = meta // {
> -    teams = [ lib.teams.jetbrains ];
> -  };
> +      meta = (lib.optionalAttrs (args ? meta) args.meta) // {
> +        teams = [ lib.teams.jetbrains ];
> +      };
> +    }
> +    // (lib.optionalAttrs (args ? passthru) args.passthru);

This isn't needed. Passing supplied args down to `constructDrv` is already handled by `extendMkDerivation`.


```suggestion
```

It'd also shadow your `passthru.tests` (etc) defined above.

Instead, you should add a default `passthru ? {}` arg declaration, and do `passthru = passthru // {` above. Additionally, `tests = passthru.tests or { } // {`
