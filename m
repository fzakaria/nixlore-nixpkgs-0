From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualbox-guest: Allow using in-tree kernel modules
Date: Thu, 04 Dec 2025 15:54:22 +0000
Message-ID: <466002.rc2589634829@nixpkgs.nixlore.dev>
In-Reply-To: <466002.patch.1ae175fe995a@nixpkgs.nixlore.dev>
References: <466002@nixpkgs.nixlore.dev> <466002.patch.1ae175fe995a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466002#discussion_r2589634829
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/virtualbox-guest.nix b/nixos/modules/virtualisation/virtualbox-guest.nix
> @@ -111,7 +117,7 @@ in
>  
>          environment.systemPackages = [ kernel.virtualboxGuestAdditions ];
>  
> -        boot.extraModulePackages = [ kernel.virtualboxGuestAdditions ];
> +        boot.extraModulePackages = lib.optional cfg.use3rdPartyModules kernel.virtualboxGuestAdditions;

```suggestion
        boot.extraModulePackages = lib.mkIf cfg.use3rdPartyModules [ kernel.virtualboxGuestAdditions ];
```
otherwise we pollute declerations.
