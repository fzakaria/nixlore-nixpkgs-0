From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/zammad: various refactorings
Date: Fri, 20 Nov 2026 16:26:15 +0000
Message-ID: <583972.rc4644924037@nixpkgs.nixlore.dev>
In-Reply-To: <583972.patch.25c2188438e2@nixpkgs.nixlore.dev>
References: <583972@nixpkgs.nixlore.dev> <583972.patch.25c2188438e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583972#discussion_r4644924037
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/zammad.nix b/nixos/modules/services/development/zammad.nix
> @@ -402,21 +405,25 @@ in
> [...]
>        after = [ "zammad-web.service" ];
>        requires = [ "zammad-web.service" ];
>        description = "Zammad websocket";
>        wantedBy = [ "multi-user.target" ];
> -      script = "./script/websocket-server.rb -b ${cfg.host} -p ${toString cfg.websocketPort} start";
> +      serviceConfig = serviceConfig // {
> +        ExecStart = "./script/websocket-server.rb -b ${cfg.host} -p ${toString cfg.websocketPort} start";
> +      };

TIL ExecStart is allowed to refer to paths that start with `./`
