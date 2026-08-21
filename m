From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/soju: sandbox soju
Date: Fri, 21 Aug 2026 15:53:42 +0000
Message-ID: <549455.rc3831695376@nixpkgs.nixlore.dev>
In-Reply-To: <549455.patch.fbb8658a1fd2@nixpkgs.nixlore.dev>
References: <549455@nixpkgs.nixlore.dev> <549455.patch.fbb8658a1fd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549455#discussion_r3831695376
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/soju.nix b/nixos/modules/services/networking/soju.nix
> @@ -154,6 +154,39 @@ in
> [...]
> +        ProtectKernelModules = true;
> +        ProtectKernelTunables = true;
> +        RestrictAddressFamilies = [
> +          "AF_UNIX"
> +          "AF_INET"
> +          "AF_INET6"
> +        ];
> +        RestrictNamespaces = [ "user" ];

This seems wrong on the surface level, although I haven't made any deep dives into the code to figure it out. If there's a good reason why soju would be creating or managing user namespaces, it would be nice to leave a comment explaining why.
