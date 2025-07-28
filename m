From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/display-managers: tty1 everywhere
Date: Mon, 28 Jul 2025 13:04:51 +0000
Message-ID: <428972.rc2236372592@nixpkgs.nixlore.dev>
In-Reply-To: <428972.rc2234487505@nixpkgs.nixlore.dev>
References: <428972@nixpkgs.nixlore.dev> <428972.rc2234487505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428972#discussion_r2236372592
X-GitHub-Login: emilazy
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

Uh, actually it just defines its own separate service from scratch, which is weird. The [upstream service file](https://git.sr.ht/~kennylevinsen/greetd/tree/827c90d05332bf929391ef5e4533189027ab289b/item/greetd.service) does have the expected `getty@tty1.service` conflict. Maybe this could use our existing abstraction for now then, but ideally we’d just move all of this stuff to upstream service files later.
