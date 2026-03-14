From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/foot: add option xdg.serverAutostart, don't hardcode package
Date: Sat, 14 Mar 2026 15:18:22 +0000
Message-ID: <493708.rc2935397639@nixpkgs.nixlore.dev>
In-Reply-To: <493708.patch.712437666997@nixpkgs.nixlore.dev>
References: <493708@nixpkgs.nixlore.dev> <493708.patch.712437666997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493708#discussion_r2935397639
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/foot/default.nix b/nixos/modules/programs/foot/default.nix
> @@ -74,10 +78,14 @@ in
>      environment = {
>        systemPackages = [ cfg.package ];
>        etc."xdg/foot/foot.ini".source = settingsFormat.generate "foot.ini" cfg.settings;
> +
> +      etc."xdg/autostart/foot-server.desktop".source =
> +        lib.mkIf cfg.xdg.serverAutostart "${cfg.package}/share/applications/foot-server.desktop";

This is not valid if the option is unset or set to false.

```
error: The option `environment.etc."xdg/autostart/foot-server.desktop".source' was accessed but has no value defined. Try setting the option.
```
