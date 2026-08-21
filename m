From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] makeSetupHook: use explicit substitution and enable structuredAttrs
Date: Fri, 21 Aug 2026 09:23:56 +0000
Message-ID: <552708.c5368040167@nixpkgs.nixlore.dev>
In-Reply-To: <552708@nixpkgs.nixlore.dev>
References: <552708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552708#issuecomment-5368040167
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fyi this broke the `npm-config-hook` in `extism-js-core`: https://hydra.nixos.org/build/342816442

That package is cross compiled to `wasm32-wasip1`, so [`stdenv.targetPlatform.node.arch` is null](https://github.com/NixOS/nixpkgs/blob/8c010e667219bb373a397301fde0aa093ddb0d50/pkgs/build-support/node/build-npm-package/hooks/default.nix#L22), causing:
```
substituteStream() in derivation npm-config-hook: ERROR: variable $npmArch is unset
```

~~Not sure what the best solution is~~

**EDIT:** With help from the staging matrix room, I have opened https://github.com/NixOS/nixpkgs/pull/555005 to fix the package
