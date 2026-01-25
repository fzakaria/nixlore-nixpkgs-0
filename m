From: "saltrocks" <saltrocks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.tree-sitter-orgmode: fix build with strictDeps
Date: Sun, 25 Jan 2026 13:33:59 +0000
Message-ID: <483635.c3796672785@nixpkgs.nixlore.dev>
In-Reply-To: <483635@nixpkgs.nixlore.dev>
References: <483635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483635#issuecomment-3796672785
X-GitHub-Login: saltrocks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 483635`
Commit: `e39f40d39b3acb6e93bdf0b0566ae20612fe25d0`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- lua55Packages.orgmode
- lua55Packages.tree-sitter-orgmode

  :white_check_mark: 11 packages built:

- lua51Packages.orgmode
- lua51Packages.tree-sitter-orgmode
- luaPackages.orgmode (lua52Packages.orgmode)
- luaPackages.tree-sitter-orgmode (lua52Packages.tree-sitter-orgmode)
- lua53Packages.orgmode
- lua53Packages.tree-sitter-orgmode
- lua54Packages.orgmode
- lua54Packages.tree-sitter-orgmode
- luajitPackages.orgmode
- luajitPackages.tree-sitter-orgmode
- vimPlugins.orgmode

---

nix log /nix/store/bpi5gsdc7bkc3npnid57327bcjpldcry-lua5.5-luafilesystem-1.8.0-1.drv
```
structuredAttrs is enabled
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/m1qgpzlhwmak58i1d5a144snlyg01zzs-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }


luafilesystem 1.8.0-1 depends on lua >= 5.1 (5.5-1 provided by VM: success)
gcc -O2 -fPIC -I/nix/store/wv1d2i3y78mxpwk2rjr3wsmj0n9cn9s3-lua-5.5.0/include -c src/lfs.c -o src/lfs.o
src/lfs.c: In function 'check_file':
src/lfs.c:335:2: error: #error unsupported Lua version
  335 | #error unsupported Lua version
      |  ^~~~~

Error: Build error: Failed compiling object src/lfs.o
```
