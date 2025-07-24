From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/peertube-runner: init module
Date: Thu, 24 Jul 2025 12:01:15 +0000
Message-ID: <427007.rc2228315932@nixpkgs.nixlore.dev>
In-Reply-To: <427007.patch.f200c10c8a1d@nixpkgs.nixlore.dev>
References: <427007@nixpkgs.nixlore.dev> <427007.patch.f200c10c8a1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427007#discussion_r2228315932
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/peertube-runner.nix b/nixos/modules/services/web-apps/peertube-runner.nix
> @@ -0,0 +1,246 @@
> [...]
> +
> +  config = lib.mkIf cfg.enable {
> +    assertions = [
> +      {
> +        assertion = !(cfg.settings ? registeredInstances);
> +        message = ''
> +          `services.peertube-runner.settings.registeredInstances` exists. Registered
> +          instances must be configured with `services.peertube-runner.instancesToRegister`.

Maybe make it more explicit that this setting is not supposed to be set? Without knowing the details behind the scenes, this sounds to me like "this is set, therefore i must also set this other thing".
```suggestion
          `services.peertube-runner.settings.registeredInstances` may not be set. Registered
          instances must be configured with `services.peertube-runner.instancesToRegister` instead.
```
