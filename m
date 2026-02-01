From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] stalwart-mail: rename to stalwart; nixos/stalwart-mail: move to stalwart
Date: Sun, 01 Feb 2026 21:07:39 +0000
Message-ID: <481815.rc2751960797@nixpkgs.nixlore.dev>
In-Reply-To: <481815.patch.12c3b561df35@nixpkgs.nixlore.dev>
References: <481815@nixpkgs.nixlore.dev> <481815.patch.12c3b561df35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481815#discussion_r2751960797
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart.nix b/nixos/modules/services/mail/stalwart.nix
> @@ -142,20 +164,24 @@ in
> [...]
> +      groups = {
> +        ${cfg.group} = { };
> +      };
> +      users = {
> +        ${cfg.user} = {
> +          isSystemUser = true;
> +          inherit (cfg) group;
> +        };

Since you introduced a user/group setting, you might want to guard this with a `mkIf cfg.user == defaultUser` (and respectively for the group). This is usually done to only create the user and group if it is unchanged. (people will set this option to linux users/groups that already exist)

Sorry for only noticing this now
