From: "xhalo32" <xhalo32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildLakePackage, leanPackages: init
Date: Tue, 07 Apr 2026 19:21:43 +0000
Message-ID: <497946.c4201619166@nixpkgs.nixlore.dev>
In-Reply-To: <497946@nixpkgs.nixlore.dev>
References: <497946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497946#issuecomment-4201619166
X-GitHub-Login: xhalo32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @nadja-y! The [repository](https://github.com/nadja-y/lean.nix) you linked doesn't seem to exist publicly. Do you currently have a working setup for developing a lake project using lakePackages?

I tried to set up something simple using just `lake new` and the Batteries library, but building a fresh project with 
```
leanPackages.buildLakePackage {
    pname = "my-project";
    version = "0.1.0";
    src = pkgs.nix-gitignore.gitignoreSource [ ] ./.;
    leanDeps = with pkgs.leanPackages; [ batteries ];
}
```

immediately failed with

```
Running phase: buildPhase
buildLakePackage: building default targets
✖ [4/11] Building Batteries.Data.Array.Merge:c.o (1.1s)
trace: .> /nix/store/hb2bs5fg5wkm04x565737qd5nh2hy5nk-gcc-wrapper-15.2.0/bin/cc -c -o /nix/store/vpp2xvvjp36vg4hnyr82a5ypjaxk5izf-lean4-batteries-4.29.0/.lake/build/ir/Batteries/Data/Array/Merge.c.o.export /nix/store/vpp2xvvjp36vg4hnyr82a5ypjaxk5izf-lean4-batteries-4.29.0/.lake/build/ir/Batteries/Data/Array/Merge.c -I /nix/store/wxarig4b3gs9g5csl4vq1fm6qm127znq-lean4-4.29.0/include -fstack-clash-protection -fdata-sections -ffunction-sections -fPIC -fvisibility=hidden -Wno-unused-command-line-argument -O3 -DNDEBUG -DLEAN_EXPORTING
info: stderr:
Assembler messages:
Fatal error: can't create /nix/store/vpp2xvvjp36vg4hnyr82a5ypjaxk5izf-lean4-batteries-4.29.0/.lake/build/ir/Batteries/Data/Array/Merge.c.o.export: Permission denied
error: external command '/nix/store/hb2bs5fg5wkm04x565737qd5nh2hy5nk-gcc-wrapper-15.2.0/bin/cc' exited with code 1
```

It might be that I'm just using it incorrectly, because when using a `lakeHash` instead, it worked.

---

EDIT:
I got it mostly working by creating a wrapped lake as follows

```
lakeWrapped = pkgs.writeShellScriptBin "lake" ''
    exec ${leanPackages.lean4}/bin/lake --packages="${lakeOverrides}" "$@"
  '';
```

although now `lake --version` (and therefore VS Code integration) no longer works for some reason...
`error: unknown long option '--version'`

Anyways, thanks for the amazing work @nadja-y ! I feel like this is a big improvement for using Nix to develop lean projects!
