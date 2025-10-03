From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: remove optional builtins prefixes from prelude functions
Date: Fri, 03 Oct 2025 21:04:05 +0000
Message-ID: <447402.c3367211535@nixpkgs.nixlore.dev>
In-Reply-To: <447402@nixpkgs.nixlore.dev>
References: <447402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447402#issuecomment-3367211535
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No need to worry. It's all working appropriately.
```
#!/usr/bin/env bash
set -euo pipefail
s="[abort baseNameOf break derivation derivationStrict dirOf false fetchGit fetchMercurial fetchTarball fetchTree fromTOML import isNull map null placeholder removeAttrs scopedImport throw toString true]"

for v in lixPackageSets.lix_2_93.lix nixVersions.nix_2_28 nixVersions.nix_2_30 nixVersions.nix_2_31; do
  "$(nix-build -A $v --no-out-link)/bin/nix-instantiate" --strict --eval --expr "$s"
done
```
Returns:
```
[ <PRIMOP> <PRIMOP> <PRIMOP> <LAMBDA> <PRIMOP> <PRIMOP> false <PRIMOP> <PRIMOP> <PRIMOP> <PRIMOP> <PRIMOP> <PRIMOP> <PRIMOP> <PRIMOP> null <PRIMOP> <PRIMOP> <PRIMOP> <PRIMOP> <PRIMOP> true ]
[ <PRIMOP> <PRIMOP> <PRIMOP> <LAMBDA> <PRIMOP> <PRIMOP> false <PRIMOP> <PRIMOP> <PRIMOP> <PRIMOP> <PRIMOP> <PRIMOP> <PRIMOP> <PRIMOP> null <PRIMOP> <PRIMOP> <PRIMOP> <PRIMOP> <PRIMOP> true ]
[ <PRIMOP> <PRIMOP> <PRIMOP> <LAMBDA> <PRIMOP> <PRIMOP> false <PRIMOP> <PRIMOP> <PRIMOP> <PRIMOP> <PRIMOP> <PRIMOP> <PRIMOP> <PRIMOP> null <PRIMOP> <PRIMOP> <PRIMOP> <PRIMOP> <PRIMOP> true ]
[ <PRIMOP> <PRIMOP> <PRIMOP> <LAMBDA> <PRIMOP> <PRIMOP> false <PRIMOP> <PRIMOP> <PRIMOP> <PRIMOP> <PRIMOP> <PRIMOP> <PRIMOP> <PRIMOP> null <PRIMOP> <PRIMOP> <PRIMOP> <PRIMOP> <PRIMOP> true ]
```
Snix is not yet published in Nixpkgs at all. It's missing the following:

1. `break`
2. `fetchMercurial`
3. `fetchTree`
4. `scopedImport`

We can ignore that. Snix will catch up, and these aren't core functions.
