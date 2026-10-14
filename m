From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: Package `fennel` separately from luarocks packages, replacing `luaPackages.fennel`
Date: Wed, 14 Oct 2026 00:19:13 +0000
Message-ID: <572037.rc4265459650@nixpkgs.nixlore.dev>
In-Reply-To: <572037.patch.da0c09db9fe8@nixpkgs.nixlore.dev>
References: <572037@nixpkgs.nixlore.dev> <572037.patch.da0c09db9fe8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572037#discussion_r4265459650
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fennel-ls/package.nix b/pkgs/by-name/fe/fennel-ls/package.nix
> @@ -21,8 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    };
>    buildInputs = [
> -    lua
> -    luaPackages.fennel
> +    fennel
>    ];
>    nativeBuildInputs = [ pandoc ];
>    makeFlags = [ "PREFIX=$(out)" ];

issue (blocking): This fails with `lua: command not found` (`Makefile:33`). fennel-ls builds with its bundled fennel by default, so it only ever needed the propagated `lua`. Could we use upstream's [`VENDOR=false`](https://git.sr.ht/~xerool/fennel-ls/tree/0.2.4/item/docs/packaging.md) mode with the nixpkgs `fennel` and `dkjson` instead? This also backports upstream [650c9c8](https://git.sr.ht/~xerool/fennel-ls/commit/650c9c82cc7d7b83309f56d8b4cc99afd21cef9d) so 0.2.4 stops warning about fennel 1.6.1.

```suggestion
  buildInputs = [
    lua5_5
    lua5_5.pkgs.dkjson
  ];
  patches = [
    # Accept fennel 1.6.1; drop once a release includes it
    (fetchpatch {
      name = "fennel-1.6.1.patch";
      url = "https://git.sr.ht/~xerool/fennel-ls/commit/650c9c82cc7d7b83309f56d8b4cc99afd21cef9d.patch";
      includes = [ "src/*" ];
      hash = "sha256-ZQB13v4jn3i21OXA8jcZiLiw0MSnPvjtvdFOW630ENg=";
    })
  ];
  # Use fennel and dkjson from nixpkgs instead of the vendored copies.
  postPatch = ''
    rm -r fennel deps
  '';
  nativeBuildInputs = [
    fennel
    makeWrapper
    pandoc
  ];
  makeFlags = [
    "PREFIX=$(out)"
    "VENDOR=false"
  ];
  postFixup = ''
    wrapProgram $out/bin/fennel-ls \
      --set-default LUA_PATH ";;" \
      --prefix LUA_PATH ";" "$LUA_PATH"
  '';
```

Needs the arguments from the line 5 suggestion. With both, it builds and both `fennel-ls --lint` and an LSP `initialize` request work. Upstream's tests pass 107, with the same 2 sandbox failures as the bundled build.
