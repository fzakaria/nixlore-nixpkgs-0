From: "Titaniumtown" <Titaniumtown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/firefox-syncserver: add PostgreSQL backend support
Date: Sun, 05 Jul 2026 23:43:14 +0000
Message-ID: <501943.rc3525839766@nixpkgs.nixlore.dev>
In-Reply-To: <501943.rc3525823070@nixpkgs.nixlore.dev>
References: <501943@nixpkgs.nixlore.dev> <501943.rc3525823070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501943#discussion_r3525839766
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firefox-syncserver.nix b/nixos/modules/services/networking/firefox-syncserver.nix
> @@ -13,7 +13,30 @@ let
>    defaultUser = "firefox-syncserver";
>  
>    dbIsLocal = cfg.database.host == "localhost";

But what about for mysql? Would something like this suffice:

```nix
  dbIsLocal =
    cfg.database.host == (if dbIsMySQL then "/run/mysqld/mysqld.sock" else "/run/postgresql");
```
