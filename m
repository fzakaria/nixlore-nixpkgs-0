From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.wrapLua: Fix the wrapper on cross
Date: Mon, 19 Jan 2026 00:58:57 +0000
Message-ID: <481464.rc2702928802@nixpkgs.nixlore.dev>
In-Reply-To: <481464.rc2702852996@nixpkgs.nixlore.dev>
References: <481464@nixpkgs.nixlore.dev> <481464.rc2702852996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481464#discussion_r2702928802
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix

> Also, I suspect that if a package that uses `wrapLua` will be needed as a native build input, it will use the target runtimeShell, but I cannot think of such a package to test this theory.

Suspicion proved to be wrong: I wrote into `pkgs/by-name/lu/lua-splicing-test/package.nix`:

```nix
{
  stdenv,
  lua54Packages,
}:

stdenv.mkDerivation (finalAttrs: {
  name = "lua-splicing-test";

  src = ./.;

  nativeBuildInputs = [
    lua54Packages.cjson
  ];
  dontBuild = true;

  installPhase = ''
    echo '{"hello": "world"}' | json2lua > $out
  '';
})
```

And then ran:

```
echo $(nix eval --json -Lf. lua54Packages.cjson | jq --raw-output .) $(nix eval --json -Lf. lua-splicing-test.nativeBuildInputs | jq --raw-output '.[0]')
```

And got the same derivation hashes.
