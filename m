From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: various improvements
Date: Tue, 14 Oct 2025 17:23:22 +0000
Message-ID: <451781.rc2429929115@nixpkgs.nixlore.dev>
In-Reply-To: <451781.patch.7081b4f992aa@nixpkgs.nixlore.dev>
References: <451781@nixpkgs.nixlore.dev> <451781.patch.7081b4f992aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451781#discussion_r2429929115
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -599,14 +606,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      (lib.mesonBool "b_pie" true)
> -
> +  ]
> +  ++ lib.optionals withVConsole [
> +    (lib.mesonOption "loadkeys-path" "${kbd}/bin/loadkeys")
> +    (lib.mesonOption "setfont-path" "${kbd}/bin/setfont")
> +  ]
> +  ++ lib.optionals withKmod [

is this path actually optional?
