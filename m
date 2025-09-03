From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nfs-ganesha: Build with Ceph and DBus support
Date: Wed, 03 Sep 2025 08:40:57 +0000
Message-ID: <432492.rc2318233690@nixpkgs.nixlore.dev>
In-Reply-To: <432492.patch.49abca3fdee3@nixpkgs.nixlore.dev>
References: <432492@nixpkgs.nixlore.dev> <432492.patch.49abca3fdee3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432492#discussion_r2318233690
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nf/nfs-ganesha/package.nix b/pkgs/by-name/nf/nfs-ganesha/package.nix
> @@ -44,6 +49,19 @@ stdenv.mkDerivation rec {
> [...]
> +    "-DUSE_FSAL_CEPH=ON"
> +    "-DUSE_FSAL_RGW=ON"
> +  ]
> +  ++ lib.optionals useDbus [
> +    "-DUSE_DBUS=ON"
> +    "-DDBUS_NO_PKGCONFIG=ON"
> +    "-DDBUS_LIBRARY_DIRS=${dbus.lib}/lib"
> +    "-DDBUS_INCLUDE_DIRS=${dbus.dev}/include/dbus-1.0\\;${dbus.lib}/lib/dbus-1.0/include"

```suggestion
    "-DDBUS_LIBRARY_DIRS=${lib.getLib dbus}/lib"
    "-DDBUS_INCLUDE_DIRS=${lib.getDev dbus}/include/dbus-1.0\\;${lib.getLib dbus}/lib/dbus-1.0/include"
```
