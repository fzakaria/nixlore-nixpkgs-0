From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wezterm: use system openssl
Date: Fri, 04 Sep 2026 10:44:47 +0000
Message-ID: <559744.rc3933223807@nixpkgs.nixlore.dev>
In-Reply-To: <559744.patch.63666b164abb@nixpkgs.nixlore.dev>
References: <559744@nixpkgs.nixlore.dev> <559744.patch.63666b164abb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559744#discussion_r3933223807
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wezterm/headless.nix b/pkgs/by-name/we/wezterm/headless.nix
> @@ -32,4 +32,6 @@ rustPlatform.buildRustPackage {
>      install -Dm644 assets/shell-integration/wezterm.sh -t $out/etc/profile.d
>      install -Dm644 ${wezterm.passthru.terminfo}/share/terminfo/w/wezterm -t $out/share/terminfo/w
>    '';
> +
> +  env.OPENSSL_NO_VENDOR = 1;

Don't we want to inherit env here?
