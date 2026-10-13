From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: Package `fennel` separately from luarocks packages, replacing `luaPackages.fennel`
Date: Tue, 13 Oct 2026 23:49:52 +0000
Message-ID: <572037.rc4265287282@nixpkgs.nixlore.dev>
In-Reply-To: <572037.patch.db662a4a3f74@nixpkgs.nixlore.dev>
References: <572037@nixpkgs.nixlore.dev> <572037.patch.db662a4a3f74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572037#discussion_r4265287282
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fennel/package.nix b/pkgs/by-name/fe/fennel/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  ];
> +
> +  makeFlags = [
> +    "LUA=${luaVersion}/bin/lua"
> +    "PREFIX=$(out)"
> +  ];
> +
> +  doCheck = true;

issue (non-blocking): The release note's `fennel.override { luaVersion = luajit; }` fails `test-cli` and `test-lua-plugin`. On Lua 5.1-compatible runtimes those tests call the interpreter by name, and with `strictDeps` it isn't on `PATH`.

```suggestion
  doCheck = true;
  # test/cli.fnl calls the interpreter by name on Lua 5.1-compatible runtimes
  nativeCheckInputs = [ luaVersion ];
```

With this, the luajit override passes all 152 tests. lua5_1 still fails because nixpkgs has no `lua5.1` binary.
