From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: add dbus support
Date: Sun, 07 Dec 2025 04:32:21 +0000
Message-ID: <452735.rc2595928788@nixpkgs.nixlore.dev>
In-Reply-To: <452735.patch.e614cf9e5bd5@nixpkgs.nixlore.dev>
References: <452735@nixpkgs.nixlore.dev> <452735.patch.e614cf9e5bd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452735#discussion_r2595928788
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libvirt-dbus/package.nix b/pkgs/by-name/li/libvirt-dbus/package.nix
> @@ -60,8 +61,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  passthru.updateScript = gitUpdater {
> -    rev-prefix = "v";
> +  passthru = {
> +    updateScript = gitUpdater {
> +      rev-prefix = "v";
> +    };
> +    tests = {
> +      inherit (nixosTests) libvirt-dbus;

```suggestion
      inherit (nixosTests) libvirtd;
```
One last thing now that the test isn't separate, otherwise that should be all
