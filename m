From: "wrbbz" <wrbbz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cf: 1.0.0-beta.18 -> 1.0.0-beta.21
Date: Fri, 23 Oct 2026 19:39:02 +0000
Message-ID: <577955.rc4363540964@nixpkgs.nixlore.dev>
In-Reply-To: <577955.patch.1b573fb4fa10@nixpkgs.nixlore.dev>
References: <577955@nixpkgs.nixlore.dev> <577955.patch.1b573fb4fa10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577955#discussion_r4363540964
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cf/cf/package.nix b/pkgs/by-name/cf/cf/package.nix

`pnpmConfigHook` only runs `patchShebangs` on the root node_modules, so the vp shim in the workspace package keeps `#!/bin/sh`, which in the Darwin sandbox is macOS bash 3.2. pnpm 12's shim looks up `sed` with `command -p`, which that bash resolves to `/usr/bin/sed`, and the sandbox hides `/usr/bin`. Same problem exists on master with beta.18; the hook itself should eventually be fixed, but a one-liner unblocks this PR:

```suggestion

  preBuild = ''
    patchShebangs packages/cli/node_modules/.bin
  '';
  
```
