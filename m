From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-full: fix build when built with GUI support
Date: Tue, 22 Jul 2025 14:08:25 +0000
Message-ID: <427338.rc2222662276@nixpkgs.nixlore.dev>
In-Reply-To: <427338.patch.0d1c07f6bf44@nixpkgs.nixlore.dev>
References: <427338@nixpkgs.nixlore.dev> <427338.patch.0d1c07f6bf44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427338#discussion_r2222662276
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/full.nix b/pkgs/applications/editors/vim/full.nix
> @@ -192,7 +193,10 @@ stdenv.mkDerivation {
>      ++ lib.optional pythonSupport python3
>      ++ lib.optional tclSupport tcl
>      ++ lib.optional rubySupport ruby
> -    ++ lib.optional sodiumSupport libsodium;
> +    ++ lib.optional sodiumSupport libsodium
> +    ++ lib.optional (
> +      (guiSupport == "gtk2" || guiSupport == "gtk3") && !stdenv.hostPlatform.isDarwin
> +    ) wayland-scanner;

I'm sketched out by this conditional. Two string tests and one platform test, neither of which are _actually_ about whether wayland works on the platform.

Instead, this seems like a separate conditional, like sodiumSupport above it, based on the intrusiveness of the linked commit.
