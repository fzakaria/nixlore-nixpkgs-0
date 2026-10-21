From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sameboy: 1.0.2 -> 1.0.5, modernize, add darwin support
Date: Wed, 21 Oct 2026 23:57:21 +0000
Message-ID: <577087.rc4343197442@nixpkgs.nixlore.dev>
In-Reply-To: <577087.patch.e636df35188c@nixpkgs.nixlore.dev>
References: <577087@nixpkgs.nixlore.dev> <577087.patch.e636df35188c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577087#discussion_r4343197442
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sameboy/package.nix b/pkgs/by-name/sa/sameboy/package.nix
> @@ -2,62 +2,103 @@
> [...]
> +
> +  postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
> +    substituteInPlace SDL/open_dialog/gtk.c \
> +      --replace-fail '"libgtk-3.so"' '"${lib.getLib gtk3}/lib/libgtk-3.so"'
> +  '';
> +
>    nativeBuildInputs = [
>      pkg-config

If the makefile skips pkg config then why is it included on Mac builds
