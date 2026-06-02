From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: use previous (25.11) UIDs for gdm-greeter-N users
Date: Tue, 02 Jun 2026 00:25:23 +0000
Message-ID: <525968.rc3337890249@nixpkgs.nixlore.dev>
In-Reply-To: <525968.patch.2fd6c75e4006@nixpkgs.nixlore.dev>
References: <525968@nixpkgs.nixlore.dev> <525968.patch.2fd6c75e4006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525968#discussion_r3337890249
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/gdm.nix b/nixos/modules/services/display-managers/gdm.nix
> @@ -45,11 +45,11 @@ let
>  
>    setSessionScript = pkgs.callPackage ../x11/display-managers/account-service-util.nix { };
>  
> -  greeterUsers = lib.genAttrs' [ null 1 2 3 4 ] (
> +  greeterUsers = lib.genAttrs' [ null 2 3 4 5 ] (

A brief comment would probably have avoided this issue. Let's add one now, to avoid it happening again in a future refactor.

Just a short sentence that highlights how changing the UIDs would lead to activation issues on systems where the old UIDs are already in use. Maybe a link to this PR or the issue, if it's still ambiguous.
