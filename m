From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/services.dictd: init gcide at 0.54
Date: Mon, 08 Sep 2025 17:42:31 +0000
Message-ID: <427615.rc2330916279@nixpkgs.nixlore.dev>
In-Reply-To: <427615.rc2330182861@nixpkgs.nixlore.dev>
References: <427615@nixpkgs.nixlore.dev> <427615.rc2330182861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427615#discussion_r2330916279
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dict/gcide/default.nix b/pkgs/servers/dict/gcide/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +stdenv.mkDerivation rec {
> +  version = "0.54";
> +
> +  pname = "dict-gcide";
> +  name = pname;
> +  dbName = pname;
> +
> +  sourceRoot = "./${pname}";

I'm gonna have to push-back a little on removing `name`, because the default behavior of `mkDerivation` seems to wanna append `-${version}` to `name` and that breaks down-stream consumers that want to use it by `pname` only.

For example, my VimRC plug-in config be similar to;

```vim
let g:dict_configurations = {'dict': {'path': 'dict', 'opts': {'definition': ['--database', 'dict-gcide']}}, 'popup': {'create_options': {}}}
```

...  and removing `name = pname;` from `pkgs/servers/dict/gcide/default.nix` would result in having to update VimRC every time this package updates too.

Currently, for testing, I'm leveraging string interpolation within VimRC stuff to obtain `pkgs.dictDBs.gcide.name` but this seems like something that'd _surprise_ new users.
