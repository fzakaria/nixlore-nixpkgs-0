From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dbus: add check for invalid configuration
Date: Tue, 13 Oct 2026 13:44:03 +0000
Message-ID: <546421.rc4259402854@nixpkgs.nixlore.dev>
In-Reply-To: <546421.rc3660643655@nixpkgs.nixlore.dev>
References: <546421@nixpkgs.nixlore.dev> <546421.rc3660643655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546421#discussion_r4259402854
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/dbus.nix b/nixos/modules/services/system/dbus.nix
> @@ -153,6 +157,34 @@ in
> [...]
> +        let
> +          dbusConfigCheck =
> +            path:
> +            pkgs.runCommand "check-dbus-config-${path.name}" { } ''
> +              shopt -s nullglob
> +
> +              check_path () {
> +                for path in $1/*.conf; do

> Include all files in <includedir>foo.d</includedir> at this point. Files in the directory are included in undefined order. Only files ending in ".conf" are included.

https://dbus.freedesktop.org/doc/dbus-daemon.1.html

Looks like its not recursive, but .conf files themselves can also `<includedir>`.
But I'm not sure how that can be reasonably supported.
