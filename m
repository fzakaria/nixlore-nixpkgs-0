From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/treefmt: add nixf-diagnose
Date: Sat, 27 Sep 2025 15:13:52 +0000
Message-ID: <438559.rc2384207687@nixpkgs.nixlore.dev>
In-Reply-To: <438559.patch.91a8fee3aaf7@nixpkgs.nixlore.dev>
References: <438559@nixpkgs.nixlore.dev> <438559.patch.91a8fee3aaf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438559#discussion_r2384207687
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/nix-remote-build.nix b/nixos/modules/config/nix-remote-build.nix
> @@ -241,7 +241,7 @@ in
>                Invalid machine specifications:
>            ''
>            + "      "
> -          + (concatStringsSep "\n      " (map (m: m.hostName) (filter (badMachine) cfg.buildMachines)));
> +          + (concatStringsSep "\n      " (map (m: m.hostName) (filter badMachine cfg.buildMachines)));

Again, this still has some redundant parens. Kinda confused why nixf isn't complaining:

```suggestion
          + concatStringsSep "\n      " (map (m: m.hostName) (filter badMachine cfg.buildMachines));
```
