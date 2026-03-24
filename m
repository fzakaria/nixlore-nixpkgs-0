From: "xhalo32" <xhalo32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildLakePackage, leanPackages: init
Date: Tue, 24 Mar 2026 00:21:08 +0000
Message-ID: <497946.c4114557795@nixpkgs.nixlore.dev>
In-Reply-To: <497946@nixpkgs.nixlore.dev>
References: <497946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497946#issuecomment-4114557795
X-GitHub-Login: xhalo32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! This is really cool! I've been waiting for mathlib to be packaged "properly" (i.e. with nix).

The dependency injection and building a binary package with this appears to be working fine but there are a couple of issues when it comes to consuming the built `.lake`.

After some trial, error and debugging, I have managed to get a local `nix-shell` development workflow to work. I am able to delete `.lake` run `nix-shell --pure` followed by `lake build` and have it reuses all the built `.olean` files so that it finishes instantly. The PR does the heavy lifting, and I only had to modify `shellHook`s and some environment variables.
The fact that this is achievable is amazing, and I'm very happy to contribute to this goal!

## Missing static libraries

One core issue of the current `buildPhase` in `buildLakePackage` is that it's not building the `static` library facets. Without this, the following shellHook development workflow doesn't work and fails with errors such as `Fatal error: can't create /nix/store/m8ngh1blaaym3g4y17qisx3vb8azbh99-lean4-batteries-4.28.0/.lake/build/ir/Batteries/Classes/Cast.c.o.export: Read-only file system`.

With the help of AI, I found that a solution is to add the suggested `lake build ... "$lib:static"` as part of the `buildPhase` in `buildLakePackage`.

## Development shell with `.lake/package-overrides.json`

During my experimentation I noticed that LEAN_PATH is not needed at all, and instead the `.lake/package-overrides.json` is the key to get lake to reuse build artifacts from nix store.

Again, with the help of AI, I was able to improve the situation by adding a `devShell` to `buildLakePackage` passthrough (see my suggestion).
The `devShell` sets up `.lake` at the root of the repository with only `package-overrides.json` containing the immediate dependencies:
```json
{"packages":[{"configFile":"lakefile","dir":"/nix/store/xfg9y72wl7r7pajjp05wdr9b31vmk3p7-lean4-batteries-4.28.0","inherited":false,"name":"batteries","type":"path"}],"schemaVersion":"1.1.0"}
```
## Development workflow

Now a `default.nix` file could contain
```
let
  pkgs = import <nixpkgs> { };
  lib = pkgs.lib;
in rec {
  package = pkgs.buildLakePackage {
    pname = "nixpkgs-lean-test";
    version = "0.1.0";
    src = lib.cleanSourceWith {
      src = ./.;
      filter =
        path: type:
        let
          relPath = lib.removePrefix (toString ./. + "/") path;
        in
        !lib.hasPrefix ".lake" relPath;
    };

    leanDeps = [
      pkgs.leanPackages.batteries
      # pkgs.leanPackages.mathlib
    ];
  };

  shell = package.devShell;
}
```
and the `devShell` works quite well -- even the VS code integration, auto-completion and go-to-definition work.

For a full sample project, see [nixpkgs-lean-test](https://github.com/xhalo32/nixpkgs-lean-test) which uses my [nixpkgs fork](https://github.com/xhalo32/nixpkgs/commit/0bfb18dadd72cdf295640273c350c615fe448181) that contains the changes I have suggested to this PR.

Unfortunately, as lake doesn't support specifying the `.lake` location, and this is just a hack to set up a `.lake` with the injected dependencies using a shellHook, removing `.lake` and running `lake build` starts cloning the dependencies as usual. This is of course expected and the user should be aware when the `.lake` directory is built using the shellHook.

## LeanSearchClient

Building `leanPackages.LeanSearchClient` fails on my machine as it tries to connect to an external service during testing (the error says `Could not parse response from LeanSearch server, error: offset 0: unexpected end of input`).

## Unanswered questions

I have not tested how my suggested changes work with `lakefile.lean`.

Another thing I am wondering about is that should `buildLakePackage` read the `lake-manifest.json` to collect the dependencies instead of the user providing `leanDeps`?

---

I'm happy to help get this PR merged and as a maintainer of a few nix packages volunteer to maintain this as well.

> _Disclaimer: I used Claude Opus 4.6 to explore the PR and fix the found issues._
