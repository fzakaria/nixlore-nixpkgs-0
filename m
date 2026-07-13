From: "dontlookherepls" <dontlookherepls@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/steam: cursor theme is not passed through to steam
Date: Mon, 13 Jul 2026 16:20:43 +0000
Message-ID: <437281.c4960138818@nixpkgs.nixlore.dev>
In-Reply-To: <437281@nixpkgs.nixlore.dev>
References: <437281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437281#issuecomment-4960138818
X-GitHub-Login: dontlookherepls
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You are setting extraPkgs in the wrong place. You should not be doing it as an override of programs.steam.package, but rather just setting programs.steam.extraPkgs itself
> 
> For example my full configuration for steam looks like this
> 
>   programs.steam = {
>     enable = true;
>     remotePlay.openFirewall = true; # Open ports in the firewall for Steam Remote Play
>     dedicatedServer.openFirewall = true; # Open ports in the firewall for Source Dedicated Server
>     extraPackages = with pkgs; [
>       volantes-cursors
>     ];
>   };

Did this workaround stop working for everyone? Currently this doesn't work for me.
