From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbootxyz-efi: 2.0.82 -> 2.0.87; modernize
Date: Tue, 29 Jul 2025 08:14:49 +0000
Message-ID: <428898.c3131210367@nixpkgs.nixlore.dev>
In-Reply-To: <428898@nixpkgs.nixlore.dev>
References: <428898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428898#issuecomment-3131210367
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing to build for me with `nixpkgs-review`. Am I testing this wrong?
```
❯ nixpkgs-review pr 428898
-> Fetching eval results from GitHub actions
-> Successfully fetched rebuilds: no local evaluation needed
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/428898/merge:refs/nixpkgs-review/1
$ git worktree add /home/pinpox/.cache/nixpkgs-review/pr-428898-1/nixpkgs ab8f079312182811c8c925a0ad542c30a876b6e9
Preparing worktree (detached HEAD ab8f07931218)
Updating files: 100% (48930/48930), done.
HEAD is now at ab8f07931218 Merge ffc901364b4825dacbfabe95a1db01e41c3a6bf8 into c383d4a9b27f72d19c7895ea631f1771afce1302

$ nix build --file /nix/store/r09kyifhi75xdxln6jsjnxj8lysrazwp-nixpkgs-review-3.4.0/lib/python3.13/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/pinpox/.cache/nixpkgs-review/pr-428898-1/nixpkgs nixpkgs-overlays=/tmp/tmp7u995erk' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr local-system x86_64-linux --argstr nixpkgs-path /home/pinpox/.cache/nixpkgs-review/pr-428898-1/nixpkgs --argstr nixpkgs-config-path /tmp/tmp7yoctpkg.nix --argstr attrs-path /home/pinpox/.cache/nixpkgs-review/pr-428898-1/attrs.nix
error: builder for '/nix/store/9dmc1a46jrnpy100mxzkfr9px485ijp3-review-shell.drv' failed with exit code 126;
       last 1 log lines:
       > /nix/store/nbrif411qgsj1h5r7rlgxxm140aj58dz-stdenv-linux/setup: line 857: source: /nix/store/9l45j0hsq8ias4mgz8y52inq6b0dwi85-netboot.xyz-efi-2.0.87: cannot execute binary file
       For full logs, run:
         nix log /nix/store/9dmc1a46jrnpy100mxzkfr9px485ijp3-review-shell.drv

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/428898
--------- Report for 'x86_64-linux' ---------
1 package built:
netbootxyz-efi

Logs can be found under:
/home/pinpox/.cache/nixpkgs-review/pr-428898-1/logs


$ /nix/store/pzldzd1lf5ylpzqvxkwrj4lb28ggybv4-nix-2.28.4/bin/nix-shell --argstr local-system x86_64-linux --argstr nixpkgs-path /home/pinpox/.cache/nixpkgs-review/pr-428898-1/nixpkgs --argstr nixpkgs-config-path /tmp/tmp7yoctpkg.nix --argstr attrs-path /home/pinpox/.cache/nixpkgs-review/pr-428898-1/attrs.nix --nix-path 'nixpkgs=/home/pinpox/.cache/nixpkgs-review/pr-428898-1/nixpkgs nixpkgs-overlays=/tmp/tmp7u995erk' /nix/store/r09kyifhi75xdxln6jsjnxj8lysrazwp-nixpkgs-review-3.4.0/lib/python3.13/site-packages/nixpkgs_review/nix/review-shell.nix
bash: source: /nix/store/9l45j0hsq8ias4mgz8y52inq6b0dwi85-netboot.xyz-efi-2.0.87: cannot execute binary file
$ git worktree remove -f /home/pinpox/.cache/nixpkgs-review/pr-428898-1/nixpkgs
```
