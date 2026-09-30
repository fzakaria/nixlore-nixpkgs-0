From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kanidm: add entry management
Date: Wed, 30 Sep 2026 13:16:19 +0000
Message-ID: <568179.rc4144982437@nixpkgs.nixlore.dev>
In-Reply-To: <568179.rc4137953919@nixpkgs.nixlore.dev>
References: <568179@nixpkgs.nixlore.dev> <568179.rc4137953919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568179#discussion_r4144982437
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
> @@ -293,6 +296,37 @@ in
>      };
>  
>      server.enable = mkEnableOption "the Kanidm server";
> +
> +    server.entryManagement = mkOption {

Ok, I agree with that. So my suggestion would be to go with `entryManagement.migrations` with a `linkFarm` as a first pass. It's an extra option level, but it leaves room for adding more entry management specific options and makes it clearer at the name that this is a set of migrations for it.

In the future if there's a desire we can add an option such as `entryManagement.mutableMigrations` or some such and the script to try and merge manual with declared.

Thoughts?
