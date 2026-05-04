From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] types.attrList: init
Date: Mon, 04 May 2026 15:30:00 +0000
Message-ID: <510698.c4372316896@nixpkgs.nixlore.dev>
In-Reply-To: <510698@nixpkgs.nixlore.dev>
References: <510698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510698#issuecomment-4372316896
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Lassulus The last two commits should help with that, giving you access to some generated definitions, and a function to transform them.

Example:
```nix
      config.process.argv = lib.modules.mapDefinitionValue (
        attr: lib.cli.toCommandLineGNU { } attr
      ) (lib.mkMerge options.process.flags.valueMeta.definitions);
```

I've also had to change your `argv` definitions to:
```nix
  config.process.argv = lib.mkMerge [
    [ "nix" ]
    (mkOrder 1100 [ "flake" ])
    (mkOrder 1101 [ "show" ])
  ];
```

Otherwise, `listOf` wouldn't pick up the ordering. This could perhaps be fixed too, in a separate PR.

Then only one issue remains: flags without explicit mkOrder default to priority 1000 (same as plain argv elements). If flags should generally sort after subcommands, users would need to use `mkBefore`/`mkAfter`/`mkOrder` explicitly.
*Maybe* something could be done by relying on module ordering (order of `evalModules` `modules`, submodule modules, `imports`, that kind of thing), but relying on that is a bit risky because of `reverseList`.
It might also make sense to pull out argv0 so that we can put `mkBefore` or something to that effect, so that users don't have to think about that, and `mkBefore` becomes the first argument, not the executable.
