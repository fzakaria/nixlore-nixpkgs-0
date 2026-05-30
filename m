From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scx-loader: init at 1.1.1, add nixos module and test
Date: Sat, 30 May 2026 14:07:10 +0000
Message-ID: <523462.rc3328846809@nixpkgs.nixlore.dev>
In-Reply-To: <523462.patch.472e7bfd454d@nixpkgs.nixlore.dev>
References: <523462@nixpkgs.nixlore.dev> <523462.patch.472e7bfd454d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523462#discussion_r3328846809
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/scheduling/scx-loader.nix b/nixos/modules/services/scheduling/scx-loader.nix
> @@ -0,0 +1,97 @@
> [...]
> +    x: x.passthru.schedulers or (throw "Scheduler not found in package ${x.name}")
> +  ) cfg.schedsPackages;
> +in
> +{
> +  options.services.scx-loader = {
> +    enable = lib.mkEnableOption ''
> +      SCX Loader service, a daemon to run schedulers from userspace using dbus. This requires kernel version 6.12 and later.
> +    '';

```suggestion
    enable = lib.mkEnableOption "SCX Loader service, a daemon to run schedulers from userspace using dbus. This requires kernel version 6.12 and later";
```
