From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "emacsPackages.wat-mode: switch to `nix-update-script`"
Date: Sat, 08 Aug 2026 17:18:11 +0000
Message-ID: <550498.c5227235124@nixpkgs.nixlore.dev>
In-Reply-To: <550498@nixpkgs.nixlore.dev>
References: <550498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550498#issuecomment-5227235124
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`P` is a generic for any emacs package, in this case - `wat-mode`: the updater doesn't work with shorter attrpaths. and by "not work" i mean:
```
Going to be running update for following packages:
 - emacs-wat-mode-0-unstable-2022-07-13

Press Enter key to continue...

Running update for:
Enqueuing group of 1 packages
 - emacs-wat-mode-0-unstable-2022-07-13: UPDATING ...
 - emacs-wat-mode-0-unstable-2022-07-13: ERROR

--- SHOWING ERROR LOG FOR emacs-wat-mode-0-unstable-2022-07-13 ----------------------

copying path '/nix/store/5ljrgyqskjl8g5kxm88a8gl8251m801x-source' from 'https://cache.nixos.org'...
+ url=
+ branch=
+ hardcode_zero_version=
+ tag_format=
+ tag_prefix=
+ tag_converter=
+ shallow_clone=
+ : ''
+ ((  4 > 0  ))
+ flag=--url=
+ shift 1
+ case "$flag" in
+ url=
+ ((  3 > 0  ))
+ flag='--tag-format=*'
+ shift 1
+ case "$flag" in
+ tag_format='*'
+ ((  2 > 0  ))
+ flag=--hardcode-zero-version
+ shift 1
+ case "$flag" in
+ hardcode_zero_version=1
+ ((  1 > 0  ))
+ flag=--shallow-clone
+ shift 1
+ case "$flag" in
+ shallow_clone=1
+ ((  0 > 0  ))
+ [[ -z '' ]]
++ nix-instantiate --eval -E 'with import ./. {}; emacsPackages.wat-mode.src.gitRepoUrl'
++ tr -d '"'
+ url=https://github.com/devonsparks/wat-mode.git
++ mktemp -d
+ tmpdir=/tmp/nix-shell-429032-3150210429/nix-shell-429249-1932042049/tmp.eptjIPBPrz
+ cloneArgs=()
+ [[ 1 == 1 ]]
+ cloneArgs+=(--depth=1)
+ [[ -n '' ]]
+ git clone --depth=1 https://github.com/devonsparks/wat-mode.git /tmp/nix-shell-429032-3150210429/nix-shell-429249-1932042049/tmp.eptjIPBPrz
Клонирование в «/tmp/nix-shell-429032-3150210429/nix-shell-429249-1932042049/tmp.eptjIPBPrz»...
+ pushd /tmp/nix-shell-429032-3150210429/nix-shell-429249-1932042049/tmp.eptjIPBPrz
/tmp/nix-shell-429032-3150210429/nix-shell-429249-1932042049/tmp.eptjIPBPrz ~/src/nixpkgs
++ git show -s --pretty=format:%cs
+ commit_date=2022-07-12
++ git show -s --pretty=format:%H
+ commit_sha=46b4df83e92c585295d659d049560dbf190fe501
+ last_tag=
+ [[ -z 1 ]]
+ last_tag=0
+ [[ ! 0 =~ ^[[:digit:]] ]]
+ new_version=0-unstable-2022-07-12
+ popd
~/src/nixpkgs
+ update-source-version emacsPackages.wat-mode 0-unstable-2022-07-12 --rev=46b4df83e92c585295d659d049560dbf190fe501 --print-changes
update-source-version: error: Failed to replace source revision '46b4df83e92c585295d659d049560dbf190fe501' to '46b4df83e92c585295d659d049560dbf190fe501' in 'emacsPackages.wat-mode'!


--- SHOWING ERROR LOG FOR emacs-wat-mode-0-unstable-2022-07-13 ----------------------
The update script for emacs-wat-mode-0-unstable-2022-07-13 failed with exit code 1
```
specifying longer path does mitigate this

> how did you get this diff
```console
#with unstableGitUpdater
$ nix-shell maintainers/scripts/update.nix --argstr package emacsPackages.manualPackages.wat-mode
$ git diff
```
