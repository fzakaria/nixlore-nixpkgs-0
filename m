From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dms-shell, dsearch, dgop, dms-greeter: init packages and NixOS modules
Date: Wed, 03 Dec 2025 21:18:11 +0000
Message-ID: <467407.rc2586638572@nixpkgs.nixlore.dev>
In-Reply-To: <467407.patch.b744e5ab0bb2@nixpkgs.nixlore.dev>
References: <467407@nixpkgs.nixlore.dev> <467407.patch.b744e5ab0bb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467407#discussion_r2586638572
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/dms-greeter.nix b/nixos/modules/services/display-managers/dms-greeter.nix
> @@ -0,0 +1,262 @@
> [...]
> +      settings = {
> +        default_session = {
> +          user = "dms-greeter";
> +          command = getExe greeterScript;
> +        };
> +        initial_session = mkIf (cfgAutoLogin.enable && (cfgAutoLogin.user != null)) {
> +          user = cfgAutoLogin.user;
> +          command = cfgAutoLogin.command;

```suggestion
          inherit (cfgAutoLogin) user command;
```
nit
