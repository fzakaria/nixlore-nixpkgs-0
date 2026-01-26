From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yajl: add bin & dev outputs
Date: Mon, 26 Jan 2026 14:30:21 +0000
Message-ID: <482332.rc2727834018@nixpkgs.nixlore.dev>
In-Reply-To: <482332.patch.d1a0864f6944@nixpkgs.nixlore.dev>
References: <482332@nixpkgs.nixlore.dev> <482332.patch.d1a0864f6944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482332#discussion_r2727834018
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -474,6 +474,21 @@ in
> [...]
> +    # argument at the end of the luarocks install command. Unfortunately
> +    # `buildLuarocksPackage` doesn't support that directly (it supports only
> +    # $LUAROCKS_EXTRA_ARGS coming right after the 0th `luarocks` argument).
> +    # Luckily since rockspecFilename is added to the installPhase command
> +    # unquoted, this can be done.
> +    preInstall = ''
> +      prev_rockspecFilename="$rockspecFilename"
> +      rockspecFilename="$rockspecFilename YAJL_INCDIR=${lib.getDev yajl}/include"

You can change the luarocks config like this:

 ```nix
  ldbus = prev.ldbus.overrideAttrs (old: {
    luarocksConfig = old.luarocksConfig // {
      variables = {
        DBUS_DIR = "${dbus.lib}";
        DBUS_ARCH_INCDIR = "${dbus.lib}/lib/dbus-1.0/include";
        DBUS_INCDIR = "${dbus.dev}/include/dbus-1.0";
      };
    };

```
which hopefully solves the issue without the nasty jack
