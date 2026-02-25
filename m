From: "timhae" <timhae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: add missing deps to buildInputs
Date: Wed, 25 Feb 2026 19:29:08 +0000
Message-ID: <493604.rc2854970580@nixpkgs.nixlore.dev>
In-Reply-To: <493604.rc2853018391@nixpkgs.nixlore.dev>
References: <493604@nixpkgs.nixlore.dev> <493604.rc2853018391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493604#discussion_r2854970580
X-GitHub-Login: timhae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anki/package.nix b/pkgs/by-name/an/anki/package.nix
> @@ -153,6 +153,8 @@ python3Packages.buildPythonApplication rec {
>    buildInputs = [
>      qt6.qtbase
>      qt6.qtsvg
> +    qt6.qtwebchannel

what do you mean with "not check"? I can see the compilation taking place:
```
-> Fetching eval results from GitHub actions
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs ad7dec6d51ce24051edd238897028414f56c910a:refs/nixpkgs-review/0
remote: Enumerating objects: 9247, done.
remote: Counting objects: 100% (5012/5012), done.
remote: Compressing objects: 100% (1719/1719), done.
remote: Total 3490 (delta 2372), reused 2522 (delta 1557), pack-reused 0 (from 0)
Receiving objects: 100% (3490/3490), 1.12 MiB | 4.66 MiB/s, done.
Resolving deltas: 100% (2372/2372), completed with 418 local objects.
From https://github.com/NixOS/nixpkgs
 + 7157cdc981e5...ad7dec6d51ce ad7dec6d51ce24051edd238897028414f56c910a -> refs/nixpkgs-review/0  (forced update)
$ git worktree prune
$ git worktree add /home/tim/.cache/nixpkgs-review/pr-493604-12/nixpkgs ad7dec6d51ce24051edd238897028414f56c910a
Preparing worktree (detached HEAD ad7dec6d51ce)
Updating files: 100% (51169/51169), done.
HEAD is now at ad7dec6d51ce Merge f0d576a127e78044495c0758613bc5fdd053ed23 into d0e2137129c9adca3ec53fc0e184893ae5d5878b
$ nix build --file /nix/store/xy3bkk3rddz09s6f1h33zxp714v7dmf6-nixpkgs-review-3.7.0/lib/python3.13/site-packages/nixpkgs_review/nix/review-shell.nix --extra-experimental-features 'nix-command no-url-literals' --nix-path 'nixpkgs=/home/tim/.cache/nixpkgs-review/pr-493604-12/nixpkgs nixpkgs-overlays=/tmp/nix-shell-6734-1730288148/tmp23306504' --no-allow-import-from-derivation --no-link --keep-going --option build-use-sandbox relaxed --argstr local-system x86_64-linux --argstr nixpkgs-path /home/tim/.cache/nixpkgs-review/pr-493604-12/nixpkgs --argstr nixpkgs-config-path /tmp/nix-shell-6734-1730288148/tmpuvrsvypt.nix --argstr attrs-path /home/tim/.cache/nixpkgs-review/pr-493604-12/attrs.nix
[2/0/17 built, 2 copied (13.7/13.7 MiB), 2.4 MiB DL] building anki-25.09.2 on ssh://tim@arm-server:    Compiling tower-service v0.3.3
```
I also ran the resulting binaries and they work fine (at least the basic functionality that I tested). See here:
```
Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/493604
--------- Report for 'x86_64-linux' ---------
8 packages built:
anki anki.doc anki.lib anki.man ki ki.dist mnemosyne mnemosyne.dist

--------- Report for 'aarch64-linux' ---------
8 packages built:
anki anki.doc anki.lib anki.man ki ki.dist mnemosyne mnemosyne.dist

Logs can be found under:
/home/tim/.cache/nixpkgs-review/pr-493604-12/logs

$ /nix/store/wxm9qds5wayqnfryk3mgqikg0v4gm98l-nix-2.31.3/bin/nix-shell --argstr local-system x86_64-linux --argstr nixpkgs-path /home/tim/.cache/nixpkgs-review/pr-493604-12/nixpkgs --argstr nixpkgs-config-path /tmp/nix-shell-6734-1730288148/tmpuvrsvypt.nix --argstr attrs-path /home/tim/.cache/nixpkgs-review/pr-493604-12/attrs.nix --nix-path 'nixpkgs=/home/tim/.cache/nixpkgs-review/pr-493604-12/nixpkgs nixpkgs-overlays=/tmp/nix-shell-6734-1730288148/tmp23306504' /nix/store/xy3bkk3rddz09s6f1h33zxp714v7dmf6-nixpkgs-review-3.7.0/lib/python3.13/site-packages/nixpkgs_review/nix/review-shell.nix

[nix-shell:~/.cache/nixpkgs-review/pr-493604-12]$ ./results/
anki-aarch64-linux/           anki.lib-x86_64-linux/        ki-aarch64-linux/             mnemosyne-aarch64-linux/
anki.doc-aarch64-linux/       anki.man-aarch64-linux/       ki.dist-aarch64-linux/        mnemosyne.dist-aarch64-linux/
anki.doc-x86_64-linux/        anki.man-x86_64-linux/        ki.dist-x86_64-linux/         mnemosyne.dist-x86_64-linux/
anki.lib-aarch64-linux/       anki-x86_64-linux/            ki-x86_64-linux/              mnemosyne-x86_64-linux/

[nix-shell:~/.cache/nixpkgs-review/pr-493604-12]$ ./results/anki-x86_64-linux/bin/anki
Starting Anki 25.09.2...
Qt info: OpenType support missing for "DejaVu Sans", script 15
2026-02-25 20:26:43,248:INFO:aqt.mediasrv: Serving on http://127.0.0.1:44727
Starting main loop...
JS warning /_anki/js/editor.js:439 No version information available for component [tex]/noerrors
JS warning /_anki/js/editor.js:439 No version information available for component [tex]/mathtools
2026-02-25 20:26:55,338:WARNING:waitress: unhandled close event
```
