From: "mayl" <mayl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMix: support for MIX_TARGET
Date: Wed, 27 Aug 2025 21:48:19 +0000
Message-ID: <437325.c3229848924@nixpkgs.nixlore.dev>
In-Reply-To: <437325@nixpkgs.nixlore.dev>
References: <437325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437325#issuecomment-3229848924
X-GitHub-Login: mayl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see.  I still think there should be no impact to rebar builds.  This PR mainly modifies where buildMix symlinks it's pre-built dependencies into, so that Mix is able to find them without the network.

My larger project (which I can't share unfortunately) is a Phoenix-Liveview app and I'm actually using deps_nix.  This fixed multiple dependencies which wouldn't build with a non-default MIX_TARGET (Thousand Island, Circuits_I2C are two that come to mind).  I didn't specifically look to see if I have any rebar deps, and I won't be able to check until tomorrow.  I haven't strayed far from a default Phoenx Liveview app so if happen to know those include rebar dependencies by default, then I haven't observed any impact.

I'm sure there's a cleaner way to do this, but it looks like nixpkgs-review succeeded:
```
✦ ❯ nix run 'nixpkgs#nixpkgs-review' -- pr 437325
No GitHub token provided via GITHUB_TOKEN variable. Falling back to local evaluation.
Tip: Install the `gh` command line tool and run `gh auth login` to authenticate.
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/437325/merge:refs/nixpkgs-review/1
remote: Enumerating objects: 3946, done.
remote: Counting objects: 100% (2258/2258), done.
remote: Compressing objects: 100% (157/157), done.
remote: Total 3946 (delta 2186), reused 2102 (delta 2101), pack-reused 1688 (from 3)
Receiving objects: 100% (3946/3946), 4.37 MiB | 21.60 MiB/s, done.
Resolving deltas: 100% (2686/2686), completed with 875 local objects.
From https://github.com/NixOS/nixpkgs
   317b66870920..909eac5aa27b  master                 -> refs/nixpkgs-review/0
 * [new ref]                   refs/pull/437325/merge -> refs/nixpkgs-review/1
$ git worktree add /home/larry/.cache/nixpkgs-review/pr-437325/nixpkgs 909eac5aa27b8e04c173a9b39588cd72bfb0f3fd
Preparing worktree (detached HEAD 909eac5aa27b)
Updating files: 100% (48825/48825), done.
HEAD is now at 909eac5aa27b git-autofixup: 0.004001 -> 0.004007 (#437662)
Local evaluation for computing rebuilds
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/larry/.cache/nixpkgs-review/pr-437325/nixpkgs nixpkgs-overlays=/tmp/tmpzkr0t9sx -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git merge --no-commit --no-ff f9e895872013b8a955af99416e4593bfa0a7ad68
Automatic merge went well; stopped before committing as requested
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/larry/.cache/nixpkgs-review/pr-437325/nixpkgs nixpkgs-overlays=/tmp/tmpzkr0t9sx -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
--------- Impacted packages on 'x86_64-linux' ---------
25 packages updated:
akkoma ex_doc ex_doc ex_doc ex_doc ex_doc ex_doc firezone-server-api firezone-server-domain firezone-server-domain firezone-server-web lexical livebook livebook livebook livebook livebook livebook livebook mobilizon next-ls pinchflat plausible pleroma protoc-gen-elixir


$ nix build --file /nix/store/jag8512m0hv88qlz6ymqwg6jl3b11j2a-nixpkgs-review-3.4.0/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/larry/.cache/nixpkgs-review/pr-437325/nixpkgs nixpkgs-overlays=/tmp/tmpzkr0t9sx' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr local-system x86_64-linux --argstr nixpkgs-path /home/larry/.cache/nixpkgs-review/pr-437325/nixpkgs --argstr nixpkgs-config-path /tmp/tmp1jnyzexr.nix --argstr attrs-path /home/larry/.cache/nixpkgs-review/pr-437325/attrs.nix
[16/219/359 built, 531 copied (2476.1/2478.2 MiB), 553.1 MiB DL] building akkoma-3.15.2 (configurePhase): /build/deps/fast_html/c_src/lexbor/source/lexbor/css/log.c: In function âlxb_css_log_formatâ
Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/437325
--------- Report for 'x86_64-linux' ---------
23 packages built:
akkoma beam26Packages.ex_doc beam26Packages.livebook beam27Packages.ex_doc beam27Packages.livebook beam28Packages.ex_doc beam28Packages.livebook beamMinimal26Packages.ex_doc beamMinimal26Packages.livebook beamMinimal27Packages.ex_doc beamMinimal27Packages.livebook beamMinimal28Packages.ex_doc livebook firezone-server firezone-server-api firezone-server-web lexical mobilizon next-ls pinchflat plausible pleroma protoc-gen-elixir

Logs can be found under:
/home/larry/.cache/nixpkgs-review/pr-437325/logs


$ /nix/store/q7v3i9ii8mp6pjasxwip4ybq79hzxj1q-nix-2.28.4/bin/nix-shell --argstr local-system x86_64-linux --argstr nixpkgs-path /home/larry/.cache/nixpkgs-review/pr-437325/nixpkgs --argstr nixpkgs-config-path /tmp/tmp1jnyzexr.nix --argstr attrs-path /home/larry/.cache/nixpkgs-review/pr-437325/attrs.nix --nix-path 'nixpkgs=/home/larry/.cache/nixpkgs-review/pr-437325/nixpkgs nixpkgs-overlays=/tmp/tmpzkr0t9sx' /nix/store/jag8512m0hv88qlz6ymqwg6jl3b11j2a-nixpkgs-review-3.4.0/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix
```
