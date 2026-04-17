From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/{kanboard, roundcube, baikal, grocy, icingaweb2, selfoss, tt-rss}: don't hard-code nginx user in service
Date: Fri, 17 Apr 2026 03:40:07 +0000
Message-ID: <510765.rc3097711841@nixpkgs.nixlore.dev>
In-Reply-To: <510765.patch.0f8dab97c999@nixpkgs.nixlore.dev>
References: <510765@nixpkgs.nixlore.dev> <510765.patch.0f8dab97c999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510765#discussion_r3097711841
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/roundcube.nix b/nixos/modules/services/mail/roundcube.nix
> @@ -256,8 +256,8 @@ in
>          upload_max_filesize = ${cfg.maxAttachmentSize}
>        '';
>        settings = lib.mapAttrs (name: lib.mkDefault) {
> -        "listen.owner" = "nginx";
> -        "listen.group" = "nginx";
> +        "listen.owner" = config.services.nginx.user;
> +        "listen.group" = config.services.nginx.user;

```suggestion
        "listen.group" = config.services.nginx.group;
```

should be group?
