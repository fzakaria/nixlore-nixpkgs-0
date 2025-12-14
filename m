From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] modemmanager: update to 1.24.2
Date: Sun, 14 Dec 2025 08:40:49 +0000
Message-ID: <470554.c3650485483@nixpkgs.nixlore.dev>
In-Reply-To: <470554@nixpkgs.nixlore.dev>
References: <470554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470554#issuecomment-3650485483
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix seems to want to rebuild everything including the kitchen sink, don't know why. Am I doing something stupid here?
```console
$ nix run 'nixpkgs#nixpkgs-review' -- pr 470554

================================================================================
PR #470554: modemmanager: update to 1.24.2
================================================================================
Author: brianmay
Branch: brianmay:modemmanager_update -> NixOS:master
State: open

Description:
----------------------------------------
<!--
^ Please summarise the changes you have done and explain why they are necessary here ^

For package updates please link to a changelog or describe changes, this helps your fellow maintainers discover breaking updates.
For new packages please briefly describe the package or provide a link to its homepage.
-->

Theory is this should fix #469173. Although having problems testing (nix wants to rebuild a lot unrelated stuff and is failing to do so). Still trying to work this out.

## Things done

<!-- Please check what applies. Note that these are not hard requirements but merely serve as information for reviewers. -->

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nix

... (truncated)
----------------------------------------

Files changed (1 files):
  - pkgs/by-name/mo/modemmanager/package.nix

----------------------------------------
Diff preview (showing first 500 lines):
----------------------------------------
----------------------------------------
================================================================================

-> Fetching eval results from GitHub actions
-> Successfully fetched rebuilds: no local evaluation needed
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs 6b9088b30e4b7b6df14e829fe2a95fcbf870aedb:refs/nixpkgs-review/0
remote: Enumerating objects: 1153, done.
remote: Counting objects: 100% (711/711), done.
remote: Compressing objects: 100% (237/237), done.
remote: Total 1153 (delta 636), reused 474 (delta 474), pack-reused 442 (from 5)
Receiving objects: 100% (1153/1153), 1.44 MiB | 5.08 MiB/s, done.
Resolving deltas: 100% (725/725), completed with 196 local objects.
From https://github.com/NixOS/nixpkgs
 + d6e35b681464...6b9088b30e4b 6b9088b30e4b7b6df14e829fe2a95fcbf870aedb -> refs/nixpkgs-review/0  (forced update)
$ git worktree add /home/brian/.cache/nixpkgs-review/pr-470554-2/nixpkgs 6b9088b30e4b7b6df14e829fe2a95fcbf870aedb
Preparing worktree (detached HEAD 6b9088b30e4b)
Updating files: 100% (50300/50300), done.
HEAD is now at 6b9088b30e4b Merge b0391d4fa216d85ab80439bb68ddde3eacb259f7 into a80284bb3d63d5da7b642e5a7060bc445bed1c71
warning: ignoring the client-specified setting 'system', because it is a restricted setting and you are not a trusted user

$ nix build --file /nix/store/ihslwbxj0y8jv0730zn2qna5vjn90pl3-nixpkgs-review-3.5.1/lib/python3.13/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/brian/.cache/nixpkgs-review/pr-470554-2/nixpkgs nixpkgs-overlays=/tmp/brian/tmp4yf11tls' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr local-system x86_64-linux --argstr nixpkgs-path /home/brian/.cache/nixpkgs-review/pr-470554-2/nixpkgs --argstr nixpkgs-config-path /tmp/brian/tmpcmbr3dc2.nix --argstr attrs-path /home/brian/.cache/nixpkgs-review/pr-470554-2/attrs.nix
warning: ignoring the client-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
error: Cannot build '/nix/store/4khqj8piqi6aa7shlyxysqyaf876jhv7-Heptabase-1.75.7.AppImage.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/2jc1v2smgzqqz9dxddcz736jspwshg2m-Heptabase-1.75.7.AppImage
       Last 18 log lines:
       > structuredAttrs is enabled
       >
       > trying https://github.com/heptameta/project-meta/releases/download/v1.75.7/Heptabase-1.75.7.AppImage
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
       > curl: (22) SSL certificate OpenSSL verify result: unable to get local issuer certificate (20)
       > Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
       >   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
       > Warning: left.
       >   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
       >   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download Heptabase-1.75.7.AppImage from any mirror
       For full logs, run:
         nix log /nix/store/4khqj8piqi6aa7shlyxysqyaf876jhv7-Heptabase-1.75.7.AppImage.drv
error: Cannot build '/nix/store/s9iapr7g1066xamqv34ad3aa5qgzqrlh-Everdo-1.9.0.AppImage.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/v3amks021i54b5kcfrnvpgb73bvr569y-Everdo-1.9.0.AppImage
       Last 13 log lines:
       > structuredAttrs is enabled
       >
       > trying https://release.everdo.net/1.9.0/Everdo-1.9.0.AppImage
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0   0     0   0     0     0     0  --:--:--  0:00:05 --:--:--     0curl: (6) Could not resolve host: release.everdo.net
       > Warning: Problem : timeout. Will retry in 1 second. 3 retries left.
       > curl: (6) Could not resolve host: release.everdo.net
       > Warning: Problem : timeout. Will retry in 2 seconds. 2 retries left.
       > curl: (6) Could not resolve host: release.everdo.net
       > Warning: Problem : timeout. Will retry in 4 seconds. 1 retry left.
       > curl: (6) Could not resolve host: release.everdo.net
       > error: cannot download Everdo-1.9.0.AppImage from any mirror
       For full logs, run:
         nix log /nix/store/s9iapr7g1066xamqv34ad3aa5qgzqrlh-Everdo-1.9.0.AppImage.drv
[20/20/28295 built (2 failed), 16/0/29551 copied (780.1/669262.8 MiB), 187.5/189506.7 MiB DL] buildierror: interrupted by the user
$ git worktree remove -f /home/brian/.cache/nixpkgs-review/pr-470554-2/nixpkgs
```
Downloading 189506.7 MiB (figure was increasing) for this seems excessive.

A simple nix build works fine though:
```console
$ nix-build default.nix -A modemmanager
these 2 derivations will be built:
  /nix/store/qv84gwxv8aj6fxmvdz90m77v7ix12aqr-source.drv
  /nix/store/kbb5b7d7h33jjfbzqsnaia3rp944acz4-modemmanager-1.24.2.drv
these 7 paths will be fetched (3.07 MiB download, 32.64 MiB unpacked):
  /nix/store/35z2x1c0465xpsd1flpj8w7q0w2k5d7a-bash-interactive-5.3p3-dev
  /nix/store/k7wa00045pmncxfd83v6jnyh8fgvs752-libgudev-238-dev
  /nix/store/pjf3yzm1mw5wh9xx44s8718b11nlblqc-libmbim-1.32.0-dev
  /nix/store/pcp02qr8rgr1iwfspnn9m5bpwqm9mldw-libqmi-1.36.0-dev
  /nix/store/29cdxxdidzpficj7dhy14zhg08qnvrc9-libqrtr-glib-1.2.2-dev
  /nix/store/bv9gpk07bb9wh6inwg65c589j9ckjasv-polkit-126-dev
  /nix/store/mckvrb88wavpca6wra146raxlf46vm93-vala-0.56.18
copying path '/nix/store/35z2x1c0465xpsd1flpj8w7q0w2k5d7a-bash-interactive-5.3p3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/k7wa00045pmncxfd83v6jnyh8fgvs752-libgudev-238-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/pjf3yzm1mw5wh9xx44s8718b11nlblqc-libmbim-1.32.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/bv9gpk07bb9wh6inwg65c589j9ckjasv-polkit-126-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/mckvrb88wavpca6wra146raxlf46vm93-vala-0.56.18' from 'https://cache.nixos.org'...
copying path '/nix/store/29cdxxdidzpficj7dhy14zhg08qnvrc9-libqrtr-glib-1.2.2-dev' from 'https://cache.nixos.org'...
building '/nix/store/qv84gwxv8aj6fxmvdz90m77v7ix12aqr-source.drv'...
structuredAttrs is enabled
[...]
```
