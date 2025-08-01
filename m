From: "starius" <starius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: update-gitHashes.py: files not committed by update.nix --argstr commit true
Date: Fri, 01 Aug 2025 03:26:38 +0000
Message-ID: <430018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430018
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Several packages use `update-gitHashes.py` script to automatically update gitHashes.json files:
```
$ git grep update-gitHashes.py
pkgs/by-name/bu/butterfly/package.nix:        command = [ ./update-gitHashes.py ];
pkgs/by-name/ma/mangayomi/update.sh:$PACKAGE_DIR/update-gitHashes.py
pkgs/by-name/mu/musicpod/package.nix:        command = [ ./update-gitHashes.py ];
pkgs/by-name/sa/saber/package.nix:        command = [ ./update-gitHashes.py ];
pkgs/by-name/ve/venera/package.nix:        command = [ ./update-gitHashes.py ];
pkgs/by-name/wi/windsend/update.sh:./update-gitHashes.py
```
I tried to use the same approach to update gitHashes of package `sideswap` which I maintain.

It works, gitHashes.json is updated, but when I run `update.nix` with `--argstr commit true`, only the first part of updateScript sequence is included into the commit (version bump and main hash update):
```nix
updateScript = _experimental-update-script-combinators.sequence [
  (gitUpdater { rev-prefix = "v"; }) # <-- It seems that only this update is included into the automatic commit.
  (_experimental-update-script-combinators.copyAttrOutputToFile "venera.pubspecSource" ./pubspec.lock.json)
  {
	command = [ ./update-gitHashes.py ];
	supportedFeatures = [ "silent" ];
  }
];
```
To demonstrate the problem, I used package `venera` and manually decreased its version in my fork: https://github.com/starius/nixpkgs/commit/c6fc38562d9e1363a930bc6dee5d08df0a50c647

Then I ran `nix-shell maintainers/scripts/update.nix --argstr package venera --argstr commit true` and got this commit as a result: https://github.com/starius/nixpkgs/commit/39172ea293e993b04e838c0e986a3d94af33ff78 . Note that it doesn't include updates of `pubspec.lock.json` and of `gitHashes.json`.

`nix-shell maintainers/scripts/update.nix --argstr package venera` updates the package to the version committed in master (everything is updated properly. including `pubspec.lock.json` and `gitHashes.json`), but it doesn't create a commit.

CC @mivorasu

---
GitHub: https://github.com/NixOS/nixpkgs/issues/430018
