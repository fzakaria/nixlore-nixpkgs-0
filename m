From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blesh: No keyboard input after latest updates
Date: Sat, 27 Jun 2026 00:58:17 +0000
Message-ID: <535733.c4814445057@nixpkgs.nixlore.dev>
In-Reply-To: <535733@nixpkgs.nixlore.dev>
References: <535733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535733#issuecomment-4814445057
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be about the substituted build output, not the runtime behavior of the patches.

The substituted `pkgs.blesh` output has empty generated hashes in `share/blesh/ble.sh` (`local hash=''` for decode.cmap/decode.bind). Forcing a local rebuild of the same package fixes those generated hashes:

```bash
nix --extra-experimental-features 'nix-command flakes' build --impure --option substitute false --expr '
let
  pkgs = import (builtins.getFlake "nixpkgs") { system = builtins.currentSystem; };
in
  pkgs.blesh.overrideAttrs (old: {
    name = "${old.pname}-${old.version}-force";
  })
'
```

The locally rebuilt output contains the expected non-empty decode.cmap/decode.bind hashes, while the substituted output does not. I also confirmed that the locally rebuilt output fixes keyboard input in the same container.
