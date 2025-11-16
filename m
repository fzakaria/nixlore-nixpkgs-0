From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-mail: remove upstream systemd service
Date: Sun, 16 Nov 2025 07:47:41 +0000
Message-ID: <460177.rc2531634115@nixpkgs.nixlore.dev>
In-Reply-To: <460177.patch.b5178ff13933@nixpkgs.nixlore.dev>
References: <460177@nixpkgs.nixlore.dev> <460177.patch.b5178ff13933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460177#discussion_r2531634115
X-GitHub-Login: h7x4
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

Would it be possible to override the bad conflicts by setting `unitConfig.Conflicts = "";` instead of vendoring the entire unit?

Otherwise, I think it's a good idea to get rid of the unit-level conflict.
