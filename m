From: "lenianiva" <lenianiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openbao: Allow openbao service sockets to be accessed by other services
Date: Tue, 31 Mar 2026 00:26:48 +0000
Message-ID: <496820.rc3012828681@nixpkgs.nixlore.dev>
In-Reply-To: <496820.rc3011389834@nixpkgs.nixlore.dev>
References: <496820@nixpkgs.nixlore.dev> <496820.rc3011389834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496820#discussion_r3012828681
X-GitHub-Login: lenianiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/openbao.nix b/nixos/modules/services/security/openbao.nix
> @@ -152,8 +164,9 @@ in
>            "@system-service"
>            "@resources"
>            "~@privileged"
> +          "@chown"
>          ];
> -        UMask = "0077";
> +        UMask = "0007";

The purpose is to make the created socket file accessible to the `openbao` group.
