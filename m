From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: Package `fennel` separately from luarocks packages, replacing `luaPackages.fennel`
Date: Tue, 13 Oct 2026 23:49:51 +0000
Message-ID: <572037.rc4265287254@nixpkgs.nixlore.dev>
In-Reply-To: <572037.patch.76d884422ce3@nixpkgs.nixlore.dev>
References: <572037@nixpkgs.nixlore.dev> <572037.patch.76d884422ce3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572037#discussion_r4265287254
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fn/fnlfmt/package.nix b/pkgs/by-name/fn/fnlfmt/package.nix
> @@ -21,13 +16,11 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-wbeWAv4xhxh7M6tRd9qpgBRtg1/fqg0AUPvh2M5f60Q=";
>    };
>  
> -  nativeBuildInputs = [ luaPackages.fennel ];
> -
> -  buildInputs = [ lua ];
> +  buildInputs = [ fennel ];

issue (blocking): Without the propagated `lua`, this fails with `lua: command not found` and then `/usr/bin/env: bad interpreter`. Restoring `lua` alone isn't enough: the build bundles the first `fennel.lua` it finds, which would be the source's own 1.3.0 copy instead of the nixpkgs 1.6.1.

```suggestion
  # The build bundles the first fennel.lua it finds; remove the vendored
  # 1.3.0 copy so it uses the one from nixpkgs.
  postPatch = ''
    rm fennel fennel.lua
  '';

  nativeBuildInputs = [ fennel ];

  buildInputs = [ lua5_5 ];
```

Needs `lua5_5` from the line 5 suggestion. With both, it builds, passes the install check, bundles 1.6.1 again and formats a test file correctly.
