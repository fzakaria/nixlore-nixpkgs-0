From: "bokicoder" <bokicoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpd-mpris: 0.4.1 -> 0.4.3
Date: Thu, 15 Jan 2026 12:22:49 +0000
Message-ID: <480061.rc2694176002@nixpkgs.nixlore.dev>
In-Reply-To: <480061.rc2691590098@nixpkgs.nixlore.dev>
References: <480061@nixpkgs.nixlore.dev> <480061.rc2691590098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480061#discussion_r2694176002
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpd-mpris/package.nix b/pkgs/by-name/mp/mpd-mpris/package.nix
> @@ -2,37 +2,31 @@
> [...]
> -  doCheck = false;
> +  vendorHash = "sha256-ugJEw02jSsfObljDaup31zoQlf2HvwDRUljD7lp7Ys4=";
>  
>    subPackages = [ "cmd/mpd-mpris" ];
>  
> +  postPatch = ''
> +    substituteInPlace services/mpd-mpris.service --replace-fail "ExecStart=" "ExecStart=$out/bin/"
> +    substituteInPlace mpd-mpris.desktop --replace-fail "Exec=" "Exec=$out/bin/"

I know that `/usr/bin/mpd-mpris` isn’t suitable for NixOS. Although `mpd-mpris` can work, from what I’ve observed it isn’t the standard approach on NixOS either. I’m just following standard practices—what problems could that cause?

- https://github.com/NixOS/nixpkgs/blob/0b23892eaa793ae51d0a9cf78093e5c95619ada9/pkgs/by-name/ma/mako/package.nix#L71

- https://github.com/NixOS/nixpkgs/blob/6fd688eaa60f66f187fffe37a3fe27c743f7c897/pkgs/by-name/mp/mpd-notification/package.nix#L53

- https://github.com/user-attachments/assets/66484554-2805-45fe-bf60-b29508fcbb0f

- https://github.com/user-attachments/assets/9a2c7339-0fa6-40b0-bb42-95d64b1c2cab
