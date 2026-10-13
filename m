From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dbus: add check for invalid configuration
Date: Tue, 13 Oct 2026 01:33:11 +0000
Message-ID: <546421.rc4253862082@nixpkgs.nixlore.dev>
In-Reply-To: <546421.rc3660643655@nixpkgs.nixlore.dev>
References: <546421@nixpkgs.nixlore.dev> <546421.rc3660643655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546421#discussion_r4253862082
X-GitHub-Login: Deric-W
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

Do you know whether sub directories are searched too?
