From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-mail: remove upstream systemd service
Date: Mon, 17 Nov 2025 18:27:02 +0000
Message-ID: <460177.rc2535116093@nixpkgs.nixlore.dev>
In-Reply-To: <460177.rc2531634115@nixpkgs.nixlore.dev>
References: <460177@nixpkgs.nixlore.dev> <460177.rc2531634115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460177#discussion_r2535116093
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart-mail.nix b/nixos/modules/services/mail/stalwart-mail.nix
> @@ -154,8 +154,8 @@ in
>      ];
>  
>      systemd = {
> -      packages = [ cfg.package ];
>        services.stalwart-mail = {
> +        description = "Stalwart Mail Server";
>          wantedBy = [ "multi-user.target" ];

Due to some systemd internals shenanigans, no you can't override Conflicts, you can only add to it. So we have to vendor the file. Also there's not much in the vendored file so it's just easier(imo) to vendor it.
