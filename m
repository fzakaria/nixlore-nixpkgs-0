From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lix: init buildMachines
Date: Tue, 07 Jul 2026 06:42:35 +0000
Message-ID: <537162.rc3534212402@nixpkgs.nixlore.dev>
In-Reply-To: <537162.patch.2619c3a59a40@nixpkgs.nixlore.dev>
References: <537162@nixpkgs.nixlore.dev> <537162.patch.2619c3a59a40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537162#discussion_r3534212402
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/lix-remote-build.nix b/nixos/modules/config/lix-remote-build.nix
> @@ -0,0 +1,220 @@
> [...]
> +  format = pkgs.formats.toml { };
> +  configFile = format.generate "machines.toml" (
> +    lib.filterAttrsRecursive (_: v: v != null) cfg.buildMachines
> +  );
> +
> +in
> +{
> +  meta.maintainers = with lib.maintainers; [ rootile ];

Maybe it makes sense to add lix team here? Not sure. And depends on whether lix maintainers actually want to be added here.
```suggestion
  meta = {
    maintainers = with lib.maintainers; [ rootile ];
    teams = [ lib.teams.lix ];
  };
```
