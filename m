From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/services: add some generalization options
Date: Fri, 24 Jul 2026 07:22:44 +0000
Message-ID: <535695.rc3643654787@nixpkgs.nixlore.dev>
In-Reply-To: <535695.rc3565042301@nixpkgs.nixlore.dev>
References: <535695@nixpkgs.nixlore.dev> <535695.rc3565042301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535695#discussion_r3643654787
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/service/systemd/service.nix b/nixos/modules/system/service/systemd/service.nix
> @@ -170,7 +212,10 @@ in
>        # TODO description;
>        wantedBy = lib.mkDefault [ "multi-user.target" ];
>        serviceConfig = {
> -        Type = lib.mkDefault "simple";
> +        ExecReload = config.systemd.mainExecReload;
> +        Type = lib.mkDefault (
> +          if (config.serviceManager.notificationProtocol == "systemd") then "notify" else "simple"

fixed in #540857
