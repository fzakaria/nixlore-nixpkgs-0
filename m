From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treefmt.withConfig: use `runCommand` in place of `runCommandLocal` in `check` drv
Date: Tue, 29 Sep 2026 07:56:54 +0000
Message-ID: <567337.c5886086572@nixpkgs.nixlore.dev>
In-Reply-To: <567337@nixpkgs.nixlore.dev>
References: <567337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567337#issuecomment-5886086572
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the thorough analysis Matt. I have the feeling that indeed, replacing with `runCommand` is not going to fix the issue at hand, namely, caching all the runtime dependencies that Treefmt needs.

On my side, I have found a workaround on my project by adding:

```nix
perSystem =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    {
      checks.treefmt-dependencies = pkgs.linkFarm "treefmt-dependencies" (
        (lib.mapAttrsToList (name: path: {
          inherit path;
          name = "formatters/${name}";
        }) config.treefmt.build.programs) # from my config of Treefmt formatters
        ++ (lib.map (drv: {
          name = "buildInputs/${drv.name}";
          path = drv.outPath;
        }) (config.treefmt.build.check null).buildInputs) # from `treefmt-nix`: git, git-lfs
      );

    treefmt = ...
```

I have the feeling that this is something that could be implemented by default in `treefmt-nix` and also in `treefmt` from `nixpkgs`, but I have no clue on where to add it properly. Perhaps it will give you ideas on how to implement it ?

Let me know if you have ideas and I can work on this.

Thank you!
