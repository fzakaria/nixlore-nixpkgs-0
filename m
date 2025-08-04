From: "xinyangli" <xinyangli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] odic-agent: 5.3.2 -> 5.3.3; Fix insecure dependencies
Date: Mon, 04 Aug 2025 05:41:35 +0000
Message-ID: <430521.c3149196511@nixpkgs.nixlore.dev>
In-Reply-To: <430521@nixpkgs.nixlore.dev>
References: <430521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430521#issuecomment-3149196511
X-GitHub-Login: xinyangli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please split the changes into 2 commits as acid-bong said! Otherwise looks good to me.

result of nixpkgs-review:
```
No GitHub token provided via GITHUB_TOKEN variable. Falling back to local evaluation.
Tip: Install the `gh` command line tool and run `gh auth login` to authenticate.
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/430521/merge:refs/nixpkgs-review/1
remote: Enumerating objects: 18, done.
remote: Counting objects: 100% (9/9), done.
Unpacking objects: 100% (18/18), 3.79 KiB | 1.90 MiB/s, done.
remote: Total 18 (delta 8), reused 8 (delta 8), pack-reused 9 (from 2)
From https://github.com/NixOS/nixpkgs
 * [new ref]                   refs/pull/430521/merge -> refs/nixpkgs-review/1
$ git worktree add /home/xin/.cache/nixpkgs-review/pr-430521/nixpkgs c35977e9e1200847ae2c06169e4cfdd42e821142
Preparing worktree (detached HEAD c35977e9e120)
Updating files: 100% (49030/49030), done.
HEAD is now at c35977e9e120 pimsync: 0.4.3 -> 0.4.4 (#430764)
Local evaluation for computing rebuilds
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/xin/.cache/nixpkgs-review/pr-430521/nixpkgs nixpkgs-overlays=/tmp/tmp_1mqj7bf -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git merge --no-commit --no-ff e3f1d3b448c8cef9dd77d80e5661ac8f26a440ac
Automatic merge went well; stopped before committing as requested
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/xin/.cache/nixpkgs-review/pr-430521/nixpkgs nixpkgs-overlays=/tmp/tmp_1mqj7bf -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
--------- Impacted packages on 'x86_64-linux' ---------
1 package added:
oidc-agent (init at 5.3.3)

warning: ignoring the client-specified setting 'system', because it is a restricted setting and you are not a trusted user

$ nix build --file /nix/store/f1x7h74a7bhdh4mfc0qlrw1811x7h6x6-nixpkgs-review-3.2.0/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/xin/.cache/nixpkgs-review/pr-430521/nixpkgs nixpkgs-overlays=/tmp/tmp_1mqj7bf' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr local-system x86_64-linux --argstr nixpkgs-path /home/xin/.cache/nixpkgs-review/pr-430521/nixpkgs --argstr nixpkgs-config-path /tmp/tmp2quj73sp.nix --argstr attrs-path /home/xin/.cache/nixpkgs-review/pr-430521/attrs.nix
warning: ignoring the client-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/430521

--------- Report for 'x86_64-linux' ---------
1 package built:
oidc-agent
```
