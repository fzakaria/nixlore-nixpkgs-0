From: "robinanterior" <robinanterior@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: check writeable dir for dbus address fallback
Date: Fri, 09 Oct 2026 14:47:16 +0000
Message-ID: <572140.rc4231378319@nixpkgs.nixlore.dev>
In-Reply-To: <572140.patch.2c0ebe772c49@nixpkgs.nixlore.dev>
References: <572140@nixpkgs.nixlore.dev> <572140.patch.2c0ebe772c49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572140#discussion_r4231378319
X-GitHub-Login: robinanterior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/wrapper.nix b/pkgs/applications/office/libreoffice/wrapper.nix
> @@ -100,7 +100,7 @@ let
>        (lib.escapeShellArg ''
>          if ! ( test -n "$DBUS_SESSION_BUS_ADDRESS" ); then
>              dbus_tmp_dir="/run/user/$(id -u)/libreoffice-dbus"
> -            if ! test -d "$dbus_tmp_dir" && test -d "/run"; then
> +            if ! test -d "$dbus_tmp_dir" && test -w "/run"; then

can you leave your pr description as a comment please
