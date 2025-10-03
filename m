From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/uptimed: add `settings`, systemd-notify, `DynamicUser`, add nixos test
Date: Fri, 03 Oct 2025 16:48:23 +0000
Message-ID: <440650.rc2402621104@nixpkgs.nixlore.dev>
In-Reply-To: <440650.patch.d38204913395@nixpkgs.nixlore.dev>
References: <440650@nixpkgs.nixlore.dev> <440650.patch.d38204913395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440650#discussion_r2402621104
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/uptimed.nix b/nixos/modules/services/system/uptimed.nix
> @@ -19,37 +20,101 @@ in
> [...]
>        description = "uptimed service";
>        wantedBy = [ "multi-user.target" ];
> 
>        serviceConfig = {
> +        Type = "notify";
>          Restart = "on-failure";
>          User = "uptimed";
> +        DynamicUser = true;

Most sendmail implementations I know, work really poor with DynamicUser as they are using SetUID.
