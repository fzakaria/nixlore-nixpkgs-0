From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] luarocks-packages.csv: fix unsupported comment + bumped luarocks-nix
Date: Tue, 31 Mar 2026 19:28:13 +0000
Message-ID: <505122.rc3017890830@nixpkgs.nixlore.dev>
In-Reply-To: <505122.rc3017282435@nixpkgs.nixlore.dev>
References: <505122@nixpkgs.nixlore.dev> <505122.rc3017282435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505122#discussion_r3017890830
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
> @@ -5563,9 +6132,13 @@ final: prev: {
> [...]
> -        description = "An XML Parser written entirely in Lua that works for Lua 5.1+";
>          maintainers = with lib.maintainers; [ teto ];
>          license.fullName = "MIT";
> +        description = "An XML Parser written entirely in Lua that works for Lua 5.1+";
> +        longDescription = ''
> +          Enables parsing a XML string into a Lua Table and
> +             converting a Lua Table to an XML string.
> +        '';

The indentation is weird because of how Lua parses `[[ ]]` multi line strings.
To avoid indentation, they need to be written as:

```lua
{
  detailed = [[
This is
a multiline
string that avoids indentation
between lines
  ]],
}
```

Many rockspecs (e.g. [ldoc](https://luarocks.org/manifests/lunarmodules/ldoc-1.5.0-1.rockspec)) don't indent text in multi-line strings correctly:

```lua
{
  detailed = [[
      This will 
      result in extra indentation
      before each line
    ]],
}
```

luarocks-nix could potentially work around this with a `detailed:gsub("%s+", " ")`.
