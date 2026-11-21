From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/zammad: various refactorings
Date: Sat, 21 Nov 2026 18:53:07 +0000
Message-ID: <583972.rc4654398829@nixpkgs.nixlore.dev>
In-Reply-To: <583972.rc4644931970@nixpkgs.nixlore.dev>
References: <583972@nixpkgs.nixlore.dev> <583972.rc4644931970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583972#discussion_r4654398829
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

Puma is

```
Status: "Puma 8.0.2: worker: { 5/30 threads, 30 available, 0 backlog }"
```
