From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixseparatedebuginfod2: init package and module
Date: Sun, 27 Jul 2025 18:12:49 +0000
Message-ID: <428845.rc2234083709@nixpkgs.nixlore.dev>
In-Reply-To: <428845.patch.22bb61d1f848@nixpkgs.nixlore.dev>
References: <428845@nixpkgs.nixlore.dev> <428845.patch.22bb61d1f848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428845#discussion_r2234083709
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/nixseparatedebuginfod2.nix b/nixos/modules/services/development/nixseparatedebuginfod2.nix
> @@ -0,0 +1,96 @@
> [...]
> +  config = lib.mkIf cfg.enable {
> +    systemd.services.nixseparatedebuginfod2 = {
> +      wantedBy = [ "multi-user.target" ];
> +      path = [ config.nix.package ];
> +      serviceConfig = {
> +        ExecStart = [
> +          (utils.escapeSystemdExecArgs [
> +            "${pkgs.nixseparatedebuginfod2}/bin/nixseparatedebuginfod2"

```suggestion
            (lib.getExe cfg.package)
```

Add a package option.
