From: "jamiahx" <jamiahx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: heroic: unable to install games on secondary drive
Date: Sun, 04 Oct 2026 08:39:25 +0000
Message-ID: <570096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570096
X-GitHub-Login: jamiahx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

attempts to install games with the Heroic Launcher on SSD fail with `OSError: [Errno 30] Read-only file system: '/opt/games'` where other install methods succeed

### Steps to reproduce

- root (and the intended game location) is a btrfs partition on an nvme drive while `/home` is on RAID1 btrfs partitions on 2 HDDs; the 2 HDDs each also have a 32GB swap partition
- `/opt` is owned by root:root with 755 permissions (also tested 777)
- `/opt/games` is owned by jamiahx:games with 775 (also tested with jamiahx:users and 777)
- `/opt/games/heroic` is owned by jamiahx:users with 775 (also tested with 777)
- attempting to install a game with the heroic launcher to `/opt/games/heroic` fails (tested with Satisfactory and Control)
- installing to the default path inside the home directory succeeds
- installing games with steam to `/opt/games/steam` with identical ownership and permissions succeeds after setting up xdg-portal
- heroic is installed with `environment.systemPackages`, tested with and without overrides for gamescope and gamemode

### Expected behaviour

successful download and install of games to the SSD

### Screenshots

_No response_

### Relevant log output
```console
An error has occurred! Try to Logout and Login on your Epic account.
[Core] INFO: Trying to re-use existing login session...[cli] INFO: Preparing download for "Control" (Calluna)...[Core] INFO: Parsing game manifest...[Core] INFO: "/opt/games/heroic" does not exist, creating...
Traceback (most recent call last):File "/nix/store/wq81kpigynnpagmjk0p9346cr934m9p3-legendary-heroic-0.20.43/bin/.legendary-wrapped", line 9, in <module>
sys.exit(main())
~~~~^^
File "/nix/store/wq81kpigynnpagmjk0p9346cr934m9p3-legendary-heroic-0.20.43/lib/python3.13/site-packages/legendary/cli.py", line 3264, in main
cli.install_game(args)
~~~~~~~~~~~~~~~~^^^^^^
File "/nix/store/wq81kpigynnpagmjk0p9346cr934m9p3-legendary-heroic-0.20.43/lib/python3.13/site-packages/legendary/cli.py", line 1000, in install_game
dlm, analysis, igame = self.core.prepare_download(game=game, base_game=base_game, base_path=args.base_path,
~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
force=args.force, max_shm=args.shared_memory,
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
...<18 lines>...
bind_ip=args.bind_ip,
^^^^^^^^^^^^^^^^^^^^^
always_use_signed_urls=args.always_use_signed_urls)
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
File "/nix/store/wq81kpigynnpagmjk0p9346cr934m9p3-legendary-heroic-0.20.43/lib/python3.13/site-packages/legendary/core.py", line 1462, in prepare_download
os.makedirs(base_path)
~~~~~~~~~~~^^^^^^^^^^^
File "<frozen os>", line 218, in makedirs
File "<frozen os>", line 228, in makedirs
OSError: [Errno 30] Read-only file system: '/opt/games'
```
### Additional context

it would take some effort to verify and get my old pc running, but I believe this setup to install games on SSD with heroic succeeded with Ubuntu (24.04 or earlier)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.8, NixOS, 26.05 (Yarara), 26.05.10769.cf5e76507c6e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/2cb00rrvmv432834jjpfcsx937k5p4dp-nixos-26.05/nixos`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/570096
