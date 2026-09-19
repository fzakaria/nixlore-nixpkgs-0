From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-nspawn: Refactor options and output
Date: Sat, 19 Sep 2026 22:28:25 +0000
Message-ID: <512577.rc4055003126@nixpkgs.nixlore.dev>
In-Reply-To: <512577.rc4052550759@nixpkgs.nixlore.dev>
References: <512577@nixpkgs.nixlore.dev> <512577.rc4052550759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512577#discussion_r4055003126
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/nspawn.nix b/nixos/modules/system/boot/systemd/nspawn.nix
> @@ -1,213 +1,103 @@
> [...]
> -          {manpage}`systemd.nspawn(5)` for details.
> -        '';
> -      };
> +    imports = [
> +      (lib.mkRenamedOptionModule [ "execConfig" ] [ "settings" "Exec" ])
> +      (lib.mkRenamedOptionModule [ "filesConfig" ] [ "settings" "Files" ])
> +      (lib.mkRenamedOptionModule [ "networkConfig" ] [ "settings" "Network" ])
> +    ];

Ok I get what you mean, will fix.
