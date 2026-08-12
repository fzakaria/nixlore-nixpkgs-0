From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kvrocks: init
Date: Wed, 12 Aug 2026 03:09:40 +0000
Message-ID: <511659.rc3763316332@nixpkgs.nixlore.dev>
In-Reply-To: <511659.rc3759673637@nixpkgs.nixlore.dev>
References: <511659@nixpkgs.nixlore.dev> <511659.rc3759673637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511659#discussion_r3763316332
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/kvrocks.nix b/nixos/modules/services/databases/kvrocks.nix
> @@ -0,0 +1,247 @@
> [...]
> +
> +      group = lib.mkOption {
> +        type = lib.types.str;
> +        default = "kvrocks";
> +        description = "Group under which kvrocks runs.";
> +      };
> +
> +      listenStream = lib.mkOption {

If AF_UNIX is not supported, would supporting listenStream be useful? I don't understand the benefit of using systemd to create sockets instead of letting kvrocks create them itself.
