From: "Qyriad" <Qyriad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbus: more fixes on Darwin
Date: Tue, 24 Feb 2026 16:29:04 +0000
Message-ID: <485980.rc2848232873@nixpkgs.nixlore.dev>
In-Reply-To: <485980.patch.171926f883a3@nixpkgs.nixlore.dev>
References: <485980@nixpkgs.nixlore.dev> <485980.patch.171926f883a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485980#discussion_r2848232873
X-GitHub-Login: Qyriad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbus/package.nix b/pkgs/by-name/db/dbus/package.nix
> @@ -56,6 +56,12 @@ stdenv.mkDerivation (finalAttrs: {
>      # We will also just remove installation of empty `${runstatedir}/dbus`
>      # and `${localstatedir}/lib/dbus` since these are useless in the package.
>      ./meson-install-dirs.patch
> +

Could you not add `"-Ddbus_session_bus_listen_address=unix:tmpdir=/tmp"` to the `lib.optionals isDarwin` section of `mesonFlags`, instead of the src patch?
