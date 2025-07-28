From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/display-managers: tty1 everywhere
Date: Mon, 28 Jul 2025 02:52:00 +0000
Message-ID: <428972.rc2234487505@nixpkgs.nixlore.dev>
In-Reply-To: <428972.patch.431a97618296@nixpkgs.nixlore.dev>
References: <428972@nixpkgs.nixlore.dev> <428972.patch.431a97618296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428972#discussion_r2234487505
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

Hope we can get this fixed at some point later…
