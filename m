From: "Stzx" <Stzx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/display-managers: tty1 everywhere
Date: Mon, 28 Jul 2025 07:04:11 +0000
Message-ID: <428972.rc2234978614@nixpkgs.nixlore.dev>
In-Reply-To: <428972.rc2234487505@nixpkgs.nixlore.dev>
References: <428972@nixpkgs.nixlore.dev> <428972.rc2234487505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428972#discussion_r2234978614
X-GitHub-Login: Stzx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/default.nix b/nixos/modules/services/display-managers/default.nix
> @@ -267,12 +267,22 @@ in
>        in
>        lib.mkIf noDmUsed (lib.mkDefault false);
>  
> +    # We can't just rely on 'Conflicts=autovt@tty1.service' because
> +    # 'switch-to-configuration switch' will start 'autovt@tty1.service'
> +    # and kill us.

Should [display-managers/greetd.nix:L75](https://github.com/NixOS/nixpkgs/pull/428972/files#diff-d9f4fd39f5b38a75adbedf0b3f6aac8e2e4e6dbdbd55ad59f49581f821ddb007L75) be replaced?
