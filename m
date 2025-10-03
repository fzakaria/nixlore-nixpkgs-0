From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/uptimed: add `settings`, systemd-notify, `DynamicUser`, add nixos test
Date: Fri, 03 Oct 2025 23:09:07 +0000
Message-ID: <440650.rc2403542351@nixpkgs.nixlore.dev>
In-Reply-To: <440650.rc2402621104@nixpkgs.nixlore.dev>
References: <440650@nixpkgs.nixlore.dev> <440650.rc2402621104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440650#discussion_r2403542351
X-GitHub-Login: h7x4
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

That's interesting, it doesn't make inherently sense to me why this would be the case. I imagined the setuid sendmail binary just switch user to the system user that owns the MTA, and not care too much about the calling user? Do you have any more details or links I could follow? Else, I could try to test it.
