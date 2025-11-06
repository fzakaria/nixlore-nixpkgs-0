From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: 4.4.8 -> 4.5.0
Date: Thu, 06 Nov 2025 15:25:45 +0000
Message-ID: <456735.rc2499435555@nixpkgs.nixlore.dev>
In-Reply-To: <456735.patch.226f0ae3f3f6@nixpkgs.nixlore.dev>
References: <456735@nixpkgs.nixlore.dev> <456735.patch.226f0ae3f3f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456735#discussion_r2499435555
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -838,6 +838,10 @@ in
>                ));
>              message = "There must be exactly one Sidekiq queue in services.mastodon.sidekiqProcesses with jobClass \"scheduler\".";
>            }
> +          {
> +            assertion = lib.versionAtLeast services.postgresql.finalPackage.version "14";

```suggestion
            assertion = lib.versionAtLeast config.services.postgresql.finalPackage.version "14";
```
