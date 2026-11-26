From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/zammad: various refactorings
Date: Thu, 26 Nov 2026 08:03:21 +0000
Message-ID: <583972.rc4705375836@nixpkgs.nixlore.dev>
In-Reply-To: <583972.rc4655193693@nixpkgs.nixlore.dev>
References: <583972@nixpkgs.nixlore.dev> <583972.rc4655193693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583972#discussion_r4705375836
X-GitHub-Login: NyCodeGHG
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

Right, I'll investigate why it doesn't work.
