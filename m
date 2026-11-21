From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/zammad: various refactorings
Date: Sat, 21 Nov 2026 21:57:58 +0000
Message-ID: <583972.rc4655193693@nixpkgs.nixlore.dev>
In-Reply-To: <583972.patch.25c2188438e2@nixpkgs.nixlore.dev>
References: <583972@nixpkgs.nixlore.dev> <583972.patch.25c2188438e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583972#discussion_r4655193693
X-GitHub-Login: SuperSandro2000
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

the 30 second watchdog is constantly being hit for me.
