From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix: Add option to auto vacuum the Nix DB
Date: Wed, 10 Dec 2025 14:04:56 +0000
Message-ID: <435438.rc2606794030@nixpkgs.nixlore.dev>
In-Reply-To: <435438.patch.6ac37e1994aa@nixpkgs.nixlore.dev>
References: <435438@nixpkgs.nixlore.dev> <435438.patch.6ac37e1994aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435438#discussion_r2606794030
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/nix-daemon.nix b/nixos/modules/services/system/nix-daemon.nix
> @@ -165,6 +165,14 @@ in
>          '';
>        };
>  
> +      vacuumDB = lib.mkOption {

IMO the name should somehow indicate that it's happening pre-start. Maybe `vacuumDBpreStart`?

Or even better, to keep a door open for making it timer-based as well:

```suggestion
      vacuumDB.preStart = lib.mkOption {
```
