From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] watt: init at 1.2.0
Date: Fri, 12 Jun 2026 06:01:15 +0000
Message-ID: <530895.rc3401061717@nixpkgs.nixlore.dev>
In-Reply-To: <530895.patch.451d7918ff45@nixpkgs.nixlore.dev>
References: <530895@nixpkgs.nixlore.dev> <530895.patch.451d7918ff45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530895#discussion_r3401061717
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/watt.nix b/nixos/modules/services/hardware/watt.nix
> @@ -0,0 +1,91 @@
> [...]
> +  cfg = config.services.watt;
> +
> +  format = pkgs.formats.toml { };
> +  cfgFile = format.generate "watt-config.toml" cfg.settings;
> +in
> +{
> +  options.services.watt = {
> +    enable = mkEnableOption "Automatic CPU speed & power optimizer for Linux";

```suggestion
    enable = mkEnableOption "automatic CPU speed & power optimizer for Linux";
```

`mkEnableOption` prefixes string arg ("Automatic ...") with "Whether to enable" so this would look inconsistent; lowercase a is correct here.
