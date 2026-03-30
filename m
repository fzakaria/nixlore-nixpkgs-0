From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openbao: Allow openbao service sockets to be accessed by other services
Date: Mon, 30 Mar 2026 18:04:23 +0000
Message-ID: <496820.rc3011382681@nixpkgs.nixlore.dev>
In-Reply-To: <496820.patch.b3b2449b855e@nixpkgs.nixlore.dev>
References: <496820@nixpkgs.nixlore.dev> <496820.patch.b3b2449b855e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496820#discussion_r3011382681
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/openbao.nix b/nixos/modules/services/security/openbao.nix
> @@ -121,15 +131,17 @@ in
>          StateDirectory = "openbao";
>          StateDirectoryMode = "0700";
>          RuntimeDirectory = "openbao";
> -        RuntimeDirectoryMode = "0700";
> +        RuntimeDirectoryMode = "0755";
>  
>          CapabilityBoundingSet = "";
> -        DynamicUser = true;

Nit: If I had to guess you moved this a few lines to group `DynamicUser`, `User` and `Group` together.

This list used to be sorted in alphabetical order. If you want to group them, feel free to move those 3 key-value-pairs into their own block, just like `StateDirectory*` and `RuntimeDirectory*` are in their own block.
