From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jay: add wayland session, shell completions, update script
Date: Tue, 03 Mar 2026 10:12:08 +0000
Message-ID: <496158.rc2877371201@nixpkgs.nixlore.dev>
In-Reply-To: <496158.patch.53c7298c6317@nixpkgs.nixlore.dev>
References: <496158@nixpkgs.nixlore.dev> <496158.patch.53c7298c6317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496158#discussion_r2877371201
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jay/package.nix b/pkgs/by-name/ja/jay/package.nix
> @@ -53,8 +56,19 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    postInstall = ''
>      install -D etc/jay.portal $out/share/xdg-desktop-portal/portals/jay.portal
>      install -D etc/jay-portals.conf $out/share/xdg-desktop-portal/jay-portals.conf
> +    install -D etc/jay.desktop $out/share/wayland-sessions/jay.desktop
> +
> +    installShellCompletion --cmd jay \

This probably breaks cross-compilation, if `jay` is a natively compiled executable we need to guard the completion with `lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform)` like https://nixos.org/manual/nixpkgs/unstable/#installshellfiles-installshellcompletion-exampleusage-guarded .
