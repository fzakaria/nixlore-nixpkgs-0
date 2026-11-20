From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/zammad: various refactorings
Date: Fri, 20 Nov 2026 16:26:57 +0000
Message-ID: <583972.rc4644931970@nixpkgs.nixlore.dev>
In-Reply-To: <583972.patch.25c2188438e2@nixpkgs.nixlore.dev>
References: <583972@nixpkgs.nixlore.dev> <583972.patch.25c2188438e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583972#discussion_r4644931970
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/zammad.nix b/nixos/modules/services/development/zammad.nix
> @@ -330,6 +330,9 @@ in
>        serviceConfig = serviceConfig // {
>          # loading all the gems takes time
>          TimeoutStartSec = 1200;
> +        Type = "notify";
> +        NotifyAccess = "all";
> +        WatchdogSec = 30;

does this mean zammad itself is designed to take advantage of systemd notify?
