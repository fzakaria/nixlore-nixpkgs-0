From: "tomrfitz" <tomrfitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: fix darwin build, add missing platform wheels
Date: Tue, 17 Mar 2026 21:43:45 +0000
Message-ID: <499992.rc2949717394@nixpkgs.nixlore.dev>
In-Reply-To: <499992.rc2942162959@nixpkgs.nixlore.dev>
References: <499992@nixpkgs.nixlore.dev> <499992.rc2942162959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499992#discussion_r2949717394
X-GitHub-Login: tomrfitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/anki-mac-helper/default.nix b/pkgs/development/python-modules/anki-mac-helper/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  pname = "anki-mac-helper";
> +  version = "0.1.1";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "ankitects";
> +    repo = "anki";
> +    rev = "25.09.2";

yes you're right, when working on this previously I encountered an issue (edit: while using `inherit`) and suspected it was due to each package referencing the other, but it must have been something else.

i'll make the amend and push, thanks for pointing it out.

nixpkgs-review output
```shell-session
$ nixpkgs-review rev HEAD
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
$ git worktree add /Users/tomrfitz/.cache/nixpkgs-review/rev-c9696811bfbb34622fe42c0f01c32facdd488849/nixpkgs e89784e9bb61539596bf49530bae18c23f550b8f
Preparing worktree (detached HEAD e89784e9bb61)
Updating files: 100% (51628/51628), done.
HEAD is now at e89784e9bb61 stdenvAdapters: add `overrideMkDerivationArgs` (#496862)
Local evaluation for computing rebuilds
$ nix-env --extra-experimental-features no-url-literals --option system aarch64-darwin -f <nixpkgs> --nix-path nixpkgs=/Users/tomrfitz/.cache/nixpkgs-review/rev-c9696811bfbb34622fe42c0f01c32facdd488849/nixpkgs nixpkgs-overlays=/var/folders/6l/nw6_9p1j7dl24bztqqbr_b4w0000gn/T/tmpz_rtqv9a -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
evaluation warning: Nixpkgs 26.05 will be the last release to support x86_64-darwin; see https://nixos.org/manual/nixpkgs/unstable/release-notes#x86_64-darwin-26.05
$ git merge --no-commit --no-ff c9696811bfbb34622fe42c0f01c32facdd488849
Auto-merging pkgs/top-level/python-packages.nix
Automatic merge went well; stopped before committing as requested
$ nix-env --extra-experimental-features no-url-literals --option system aarch64-darwin -f <nixpkgs> --nix-path nixpkgs=/Users/tomrfitz/.cache/nixpkgs-review/rev-c9696811bfbb34622fe42c0f01c32facdd488849/nixpkgs nixpkgs-overlays=/var/folders/6l/nw6_9p1j7dl24bztqqbr_b4w0000gn/T/tmpz_rtqv9a -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
evaluation warning: Nixpkgs 26.05 will be the last release to support x86_64-darwin; see https://nixos.org/manual/nixpkgs/unstable/release-notes#x86_64-darwin-26.05
--------- Impacted packages on 'aarch64-darwin' ---------
4 packages added:
python313Packages.anki-audio (init at 0.1.0) python313Packages.anki-mac-helper (init at 0.1.1) python314Packages.anki-audio (init at 0.1.0) python314Packages.anki-mac-helper (init at 0.1.1)

3 packages updated:
anki ki mnemosyne

$ nom build --file /nix/store/69r4ha4fga1xyx9bz47my21pkqy5cqjf-nixpkgs-review-3.6.0/lib/python3.13/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/Users/tomrfitz/.cache/nixpkgs-review/rev-c9696811bfbb34622fe42c0f01c32facdd488849/nixpkgs nixpkgs-overlays=/var/folders/6l/nw6_9p1j7dl24bztqqbr_b4w0000gn/T/tmpz_rtqv9a' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --argstr local-system aarch64-darwin --argstr nixpkgs-path /Users/tomrfitz/.cache/nixpkgs-review/rev-c9696811bfbb34622fe42c0f01c32facdd488849/nixpkgs --argstr nixpkgs-config-path /var/folders/6l/nw6_9p1j7dl24bztqqbr_b4w0000gn/T/tmpmgzygk_v.nix --argstr attrs-path /Users/tomrfitz/.cache/nixpkgs-review/rev-c9696811bfbb34622fe42c0f01c32facdd488849/attrs.nix
Finished at 17:39:18 after 3s
--------- Report for 'aarch64-darwin' ---------
16 packages built:
[anki](file:///Users/tomrfitz/.cache/nixpkgs-review/rev-c9696811bfbb34622fe42c0f01c32facdd488849/logs/anki-aarch64-darwin.log) [anki.doc](file:///Users/tomrfitz/.cache/nixpkgs-review/rev-c9696811bfbb34622fe42c0f01c32facdd488849/logs/anki.doc-aarch64-darwin.log) [anki.lib](file:///Users/tomrfitz/.cache/nixpkgs-review/rev-c9696811bfbb34622fe42c0f01c32facdd488849/logs/anki.lib-aarch64-darwin.log) [anki.man](file:///Users/tomrfitz/.cache/nixpkgs-review/rev-c9696811bfbb34622fe42c0f01c32facdd488849/logs/anki.man-aarch64-darwin.log) [ki](file:///Users/tomrfitz/.cache/nixpkgs-review/rev-c9696811bfbb34622fe42c0f01c32facdd488849/logs/ki-aarch64-darwin.log) [ki.dist](file:///Users/tomrfitz/.cache/nixpkgs-review/rev-c9696811bfbb34622fe42c0f01c32facdd488849/logs/ki.dist-aarch64-darwin.log) [mnemosyne](file:///Users/tomrfitz/.cache/nixpkgs-review/rev-c9696811bfbb34622fe42c0f01c32facdd488849/logs/mnemosyne-aarch64-darwin.log) [mnemosyne.dist](file:///Users/tomrfitz/.cache/nixpkgs-review/rev-c9696811bfbb34622fe42c0f01c32facdd488849/logs/mnemosyne.dist-aarch64-darwin.log) [python313Packages.anki-audio](file:///Users/tomrfitz/.cache/nixpkgs-review/rev-c9696811bfbb34622fe42c0f01c32facdd488849/logs/python313Packages.anki-audio-aarch64-darwin.log) [python313Packages.anki-audio.dist](file:///Users/tomrfitz/.cache/nixpkgs-review/rev-c9696811bfbb34622fe42c0f01c32facdd488849/logs/python313Packages.anki-audio.dist-aarch64-darwin.log) [python313Packages.anki-mac-helper](file:///Users/tomrfitz/.cache/nixpkgs-review/rev-c9696811bfbb34622fe42c0f01c32facdd488849/logs/python313Packages.anki-mac-helper-aarch64-darwin.log) [python313Packages.anki-mac-helper.dist](file:///Users/tomrfitz/.cache/nixpkgs-review/rev-c9696811bfbb34622fe42c0f01c32facdd488849/logs/python313Packages.anki-mac-helper.dist-aarch64-darwin.log) [python314Packages.anki-audio](file:///Users/tomrfitz/.cache/nixpkgs-review/rev-c9696811bfbb34622fe42c0f01c32facdd488849/logs/python314Packages.anki-audio-aarch64-darwin.log) [python314Packages.anki-audio.dist](file:///Users/tomrfitz/.cache/nixpkgs-review/rev-c9696811bfbb34622fe42c0f01c32facdd488849/logs/python314Packages.anki-audio.dist-aarch64-darwin.log) [python314Packages.anki-mac-helper](file:///Users/tomrfitz/.cache/nixpkgs-review/rev-c9696811bfbb34622fe42c0f01c32facdd488849/logs/python314Packages.anki-mac-helper-aarch64-darwin.log) python314Packages.anki-mac-helper.dist

Logs can be found under:
[/Users/tomrfitz/.cache/nixpkgs-review/rev-c9696811bfbb34622fe42c0f01c32facdd488849/logs](file:///Users/tomrfitz/.cache/nixpkgs-review/rev-c9696811bfbb34622fe42c0f01c32facdd488849/logs)

$ /nix/store/qkc1silw07m48blrls2v5qddprvbznkf-nix-output-monitor-2.1.8/bin/nom-shell --argstr local-system aarch64-darwin --argstr nixpkgs-path /Users/tomrfitz/.cache/nixpkgs-review/rev-c9696811bfbb34622fe42c0f01c32facdd488849/nixpkgs --argstr nixpkgs-config-path /var/folders/6l/nw6_9p1j7dl24bztqqbr_b4w0000gn/T/tmpmgzygk_v.nix --argstr attrs-path /Users/tomrfitz/.cache/nixpkgs-review/rev-c9696811bfbb34622fe42c0f01c32facdd488849/attrs.nix --nix-path 'nixpkgs=/Users/tomrfitz/.cache/nixpkgs-review/rev-c9696811bfbb34622fe42c0f01c32facdd488849/nixpkgs nixpkgs-overlays=/var/folders/6l/nw6_9p1j7dl24bztqqbr_b4w0000gn/T/tmpz_rtqv9a' /nix/store/69r4ha4fga1xyx9bz47my21pkqy5cqjf-nixpkgs-review-3.6.0/lib/python3.13/site-packages/nixpkgs_review/nix/review-shell.nix
```
