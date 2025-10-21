From: "Keksgesicht" <Keksgesicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/installer: add new options to customize sd-card image creation
Date: Tue, 21 Oct 2025 21:37:05 +0000
Message-ID: <450774.rc2449768677@nixpkgs.nixlore.dev>
In-Reply-To: <450774.rc2448376089@nixpkgs.nixlore.dev>
References: <450774@nixpkgs.nixlore.dev> <450774.rc2448376089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450774#discussion_r2449768677
X-GitHub-Login: Keksgesicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/sd-card/sd-image.nix b/nixos/modules/installer/sd-card/sd-image.nix
> @@ -128,6 +142,15 @@ in
>        '';
>      };
>  
> +    rootImage = mkOption {

The result of the operation and how this is used inside `buildCommands` is as an complete img file. This is essentially the root partition this can be used later then booting the sd-card image.
We could talk about adding "Creator" to the name, but for someone it could make sense to pass an already build partition image he has on his disk. You do not have to use this to override the filesystem creator itself.
