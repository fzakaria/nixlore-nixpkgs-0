From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] homebox: 0.25.0 -> 0.26.2
Date: Wed, 15 Jul 2026 12:44:20 +0000
Message-ID: <532071.rc3587307753@nixpkgs.nixlore.dev>
In-Reply-To: <532071.rc3585697827@nixpkgs.nixlore.dev>
References: <532071@nixpkgs.nixlore.dev> <532071.rc3585697827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532071#discussion_r3587307753
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/homebox.nix b/nixos/modules/services/web-apps/homebox.nix
> @@ -121,58 +148,92 @@ in
> [...]
> -      preStart = ''
> -        "${pkgs.coreutils}/bin/rm" -rf /var/lib/homebox/tmp
> -        "${pkgs.coreutils}/bin/mkdir" -p /var/lib/homebox/tmp
> +    systemd.services.homebox-setup = mkIf pepperDefault {
> +      script = ''
> +        if [ ! -r "$STATE_DIRECTORY"/api-pepper-secret ]; then
> +          openssl rand -base64 48 > "$STATE_DIRECTORY"/api-pepper-secret
> +          chmod 400 "$STATE_DIRECTORY"/api-pepper-secret

Just read up on umask and that makes great sense.
