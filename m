From: "asumbek" <asumbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steel{,-language-server}: stop setting default `STEEL_HOME`
Date: Sat, 25 Jul 2026 04:11:07 +0000
Message-ID: <539326.c5076865228@nixpkgs.nixlore.dev>
In-Reply-To: <539326@nixpkgs.nixlore.dev>
References: <539326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539326#issuecomment-5076865228
X-GitHub-Login: asumbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried a naive testing with patching `steel` binary (below is the derivation):
```nix
symlinkJoin {
  name = "steel-patched";
  paths = [ steel ];
  nativeBuildInputs = [ makeWrapper ];
  postBuild = ''
    wrapProgram $out/bin/steel \
      --prefix STEEL_SEARCH_PATHS : "$out/lib/steel/cogs" \
      --set-default STEEL_HOME './.steel'
  '';
}
```
Ran the `steel`, tried to `(require ...)` one of the lib inside the `cogs`, and it seems to work just fine.
