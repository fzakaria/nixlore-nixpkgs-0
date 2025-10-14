From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: various improvements
Date: Tue, 14 Oct 2025 21:08:44 +0000
Message-ID: <451781.rc2430469256@nixpkgs.nixlore.dev>
In-Reply-To: <451781.rc2429929115@nixpkgs.nixlore.dev>
References: <451781@nixpkgs.nixlore.dev> <451781.rc2429929115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451781#discussion_r2430469256
X-GitHub-Login: nikstur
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

When you don't have a kernel that can dynamically load kernels, you don't need kmod.
