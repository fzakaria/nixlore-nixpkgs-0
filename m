From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/{autoUpgrade,switchable-system}: introduce the concepts of switch inhibitors and reboot triggers
Date: Fri, 02 Jan 2026 17:11:32 +0000
Message-ID: <473282.rc2658089305@nixpkgs.nixlore.dev>
In-Reply-To: <473282.patch.f10d0e14eeee@nixpkgs.nixlore.dev>
References: <473282@nixpkgs.nixlore.dev> <473282.patch.f10d0e14eeee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473282#discussion_r2658089305
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -197,133 +218,205 @@ in
> [...]
> -          "--refresh"
> -          "--flake ${cfg.flake}"
> +  config = lib.mkMerge [
> +
> +    {
> +      system = {
> +        autoUpgrade.rebootTriggers = [
> +          config.system.build.initialRamdisk

This broke nixos containers 😢 

E.g. `nix-build -A nixosTests.containers-ip` on master fails with:

```
       error: attribute 'initialRamdisk' missing
       at /home/pwy/x/nixpkgs/nixos/modules/tasks/auto-upgrade.nix:226:11:
          225|         autoUpgrade.rebootTriggers = [
          226|           config.system.build.initialRamdisk
             |           ^
          227|           config.system.build.kernel
```

Let me see how easily it can be fixed.
