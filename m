From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualbox-guest: Allow using in-tree kernel modules
Date: Mon, 01 Dec 2025 23:01:10 +0000
Message-ID: <466002.rc2579014520@nixpkgs.nixlore.dev>
In-Reply-To: <466002.rc2572804657@nixpkgs.nixlore.dev>
References: <466002@nixpkgs.nixlore.dev> <466002.rc2572804657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466002#discussion_r2579014520
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/virtualbox-guest.nix b/nixos/modules/virtualisation/virtualbox-guest.nix
> @@ -111,7 +117,8 @@ in
>  
>          environment.systemPackages = [ kernel.virtualboxGuestAdditions ];
>  
> -        boot.extraModulePackages = [ kernel.virtualboxGuestAdditions ];
> +        boot.extraModulePackages =
> +          [ ] ++ lib.optional cfg.use3rdPartyModules kernel.virtualboxGuestAdditions;

Done
