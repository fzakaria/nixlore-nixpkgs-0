From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/emptty: init module
Date: Tue, 11 Aug 2026 19:55:27 +0000
Message-ID: <537820.rc3761249703@nixpkgs.nixlore.dev>
In-Reply-To: <537820.patch.6ad223a332e1@nixpkgs.nixlore.dev>
References: <537820@nixpkgs.nixlore.dev> <537820.patch.6ad223a332e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537820#discussion_r3761249703
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/emptty.nix b/nixos/modules/services/display-managers/emptty.nix
> @@ -0,0 +1,111 @@
> [...]
> +        generic = {
> +          enable = true;
> +          execCmd = "exec ${lib.getExe cfg.package} --daemon --config ${settingsFormat "config" cfg.settings}";
> +        };
> +        emptty = {
> +          settings = {
> +            TTY_NUMBER = 1;
> +            SWITCH_TTY = lib.mkDefault true;

I think it's reasonable to have the service autoselect by default if only one session is installed.

```suggestion
            SWITCH_TTY = lib.mkDefault true;
            AUTO_SELECTION = lib.mkDefault true;
```
