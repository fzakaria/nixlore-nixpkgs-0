From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.command-not-found: init
Date: Tue, 28 Apr 2026 22:51:08 +0000
Message-ID: <512785.rc3157677467@nixpkgs.nixlore.dev>
In-Reply-To: <512785@nixpkgs.nixlore.dev>
References: <512785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512785#discussion_r3157677467
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/command-not-found/default.nix b/nixos/tests/command-not-found/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +      cfgWithoutCommandNotFound = nodes.machineWithoutCommandNotFound.programs.command-not-found;
> +      cfgMinimalProfile = nodes.machineMinimalProfile.programs.command-not-found;
> +    in
> +
> +    # Check auto-enable config priority.
> +    assert cfg.enable;
> +    assert !cfgWithoutCommandNotFound.enable;
> +    assert !cfgMinimalProfile.enable;

```suggestion
    in

    # Check auto-enable config priority.
    assert cfg.enable;
    assert !nodes.machineWithoutCommandNotFound.programs.command-not-found.enable;
    assert !nodes.machineMinimalProfile.programs.command-not-found.enable;
```
