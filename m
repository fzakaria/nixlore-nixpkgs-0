From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sphinxcontrib-newsfeed: make it work with sphinx 9.1
Date: Wed, 25 Feb 2026 11:37:14 +0000
Message-ID: <493590.c3958662683@nixpkgs.nixlore.dev>
In-Reply-To: <493590@nixpkgs.nixlore.dev>
References: <493590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493590#issuecomment-3958662683
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git i/tamal/manifest.kdl w/tamal/manifest.kdl
index 68e1f3c..6a4cbf8 100644
--- i/tamal/manifest.kdl
+++ w/tamal/manifest.kdl
@@ -6,6 +6,7 @@ default-hash-algorithm BLAKE3
 patches {
        flyspray-module "../patch/flyspray-module.patch"
        lager-0.1.2 "https://patch-diff.githubusercontent.com/raw/NixOS/nixpkgs/pull/493363.patch"
+       sphinx-newsfeed-with-9.1 "https://patch-diff.githubusercontent.com/raw/NixOS/nixpkgs/pull/493590.patch"
 }
 inputs {
        nixpkgs {
@@ -17,7 +18,7 @@ inputs {
                        $ git ls-remote --heads "https://github.com/NixOS/nixpkgs.git" --refs "refs/heads/nixpkgs-unstable"
                        | cut -f1
                }
-               patches flyspray-module lager-0.1.2
+               patches flyspray-module lager-0.1.2 sphinx-newsfeed-with-9.1
        }
        nixtamal {
                darcs {
```

Using this patch “as is” allows `khal` to build for me. The newsfeed tests passed for me too.

```console
$ nix repl --file tamal/default.nix
Nix 2.31.3
Type :? for help.
Loading installable ''...
Added 15 variables.
Qwen2_5-Coder-14B-Instruct, Qwen3-Coder-Next, dash-nix, home-manager, hosts, ikbaeb-th, nixos-hardware, nixpkgs, nixtamal, nixtamal-site, nvim-tree-sitter-unicode-conceal, pl-pretty, soupault-plugins, sugilite256, system-manager
nix-repl> p = import nixpkgs { } 

nix-repl> :b p.khal  

This derivation produced the following outputs:
  dist -> /nix/store/a6fymqgkii6lv9nyirqrzd6f8jfw14lh-khal-0.13.0-dist
  doc -> /nix/store/qiaca8qqdzchnbw7fycnj7i75sfj0wgg-khal-0.13.0-doc
  man -> /nix/store/dahzns7frmlq2m3bkwrls8vclia3r1vd-khal-0.13.0-man
  out -> /nix/store/xjawk6wfm04cgabkfr628mdvlynvhqvj-khal-0.13.0
```
