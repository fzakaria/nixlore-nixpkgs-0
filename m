From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/services: add some generalization options
Date: Sun, 28 Jun 2026 11:26:25 +0000
Message-ID: <535695.rc3487789204@nixpkgs.nixlore.dev>
In-Reply-To: <535695.patch.aae4936e0734@nixpkgs.nixlore.dev>
References: <535695@nixpkgs.nixlore.dev> <535695.patch.aae4936e0734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535695#discussion_r3487789204
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/service/systemd/service.nix b/nixos/modules/system/service/systemd/service.nix
> @@ -170,7 +183,15 @@ in
> [...]
>        serviceConfig = {
> -        Type = lib.mkDefault "simple";
> +        ExecReload = config.systemd.mainExecReload;
> +        Type = lib.mkDefault (
> +          if
> +            (config.serviceManager.notificationProtocol == "systemd" && config.process.reloadCommand != null)
> +          then
> +            "notify-reload"

unfortunately we cannot infer this ... we would need a separate option to store this... let's keep it simple logic for now and say `"notify"` instead of `"notify-reload"` and give this some more thought... 🤔
