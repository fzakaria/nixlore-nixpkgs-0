From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dbus: add check for invalid configuration
Date: Sat, 17 Oct 2026 10:08:13 +0000
Message-ID: <546421.rc4302303291@nixpkgs.nixlore.dev>
In-Reply-To: <546421.rc4300464280@nixpkgs.nixlore.dev>
References: <546421@nixpkgs.nixlore.dev> <546421.rc4300464280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546421#discussion_r4302303291
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/dbus.nix b/nixos/modules/services/system/dbus.nix
> @@ -153,6 +157,43 @@ in
> [...]
> +
> +      # ensure that all the imported dbus configurations are at least valid XML
> +      system.checks = lib.mkIf cfg.enableConfigCheck [
> +        (pkgs.runCommand "check-dbus-config"
> +          {
> +            inherit (cfg) packages;
> +            inherit configDir;
> +            nativeBuildInputs = [ pkgs.libxml2 ];

It looks like `callPackage` makes a package available for cross-compilation, but that is only required if the package gets consumed by another derivation. On the consuming side it gets handled by the `stdenv` so this should work as-is.

Automatic conversion of `nativeBuildInputs`:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/make-derivation.nix#L559-L565

`__spliced` through `callPackage`
https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/splice.nix
