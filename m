From: "Kitt3120" <Kitt3120@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: davinci-resolve: segfaulting
Date: Sun, 26 Oct 2025 16:49:13 +0000
Message-ID: <448456.c3448690055@nixpkgs.nixlore.dev>
In-Reply-To: <448456@nixpkgs.nixlore.dev>
References: <448456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448456#issuecomment-3448690055
X-GitHub-Login: Kitt3120
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, thanks for the recommendation! I am currently building a5fd9699, which is still the first iteration of my git bisect. Coincidentally, that commit is from September 9th. So this will probably still be a good commit.

Building my system takes about 40 minutes though, as I am building my full config to get accurate results, and it is downloading the different versions of DaVinci.

  Click to show additional edits
Edit: I have to build rocm-combined (rocsparse-6.3.3 + rocsolver-6.3.3) on this commit, they are not in cache :( Still building against a5fd9699. It's the last package for this build.

Edit 2: Build successfully, and my DaVinci is already broken on a5fd9699 (September 9th)! Now trying 12b72810 (August 16th)

Edit 3: 12b72810 (August 16th) is also broken already. Trying e2d46849 (August 3rd). Luckily, the bisect steps are getting smaller. Less changes, less rebuilding of pkgs, faster iterations. While e2d46849 (August 3rd) is building, I tried d325fb706a557c622f731022d8e6d9c871fa6229 (July 19th) once more just to be sure, and DaVinci is indeed working, even without rebooting or restarting my user session. So my bad commit is 100 % somewhere between July 19th and August 16th.

Edit 4: e2d46849 (August 3rd) is good. Trying c4b29de3 (August 10th)

Edit 5:

🎉

By doing git bisect, I found out that for me, 7ce0aff3713917f58de6025a19de17a77a0d84d4 (August 6th) is the first bad commit in **nixos-unstable**. **It is the update from mesa 25.1.7 to 25.2.0**. Since then, DaVinci has been broken for me. Last good commit on nixos-unstable is 599ddd2b79331c1e6153e1659bdaab65d62c4c82.

On master, that first bad commit is 46c0a3f76d33705bb5e67b8188a3c18d305c2860 (https://github.com/NixOS/nixpkgs/pull/425843). However, that commit has a mistake in it, resulting in mesa failing to build. e3529ca31626f6d75624471d048c7c3ef302ac51 (https://github.com/NixOS/nixpkgs/pull/431543) must be used instead. It's a fixup. On this commit, DaVinci will fail for me. Tthe last good commit on master, right before the mesa update, is 6a3784ae8d9c64747254162388331f4c59e8ea40. DaVinci works on this one for me.

  Here's my bisect log. Skipped means that I was not able to build my config on that commit.
```
# bad: [1eea40e3d6eccdd6b568a5665a713980f024bec5] kea: mark broken on darwin (#455916)
# good: [d325fb706a557c622f731022d8e6d9c871fa6229] python3Packages.zabbix-utils: 2.0.2 -> 2.0.3 (#424466)
git bisect start 'HEAD' 'd325fb706a557c622f731022d8e6d9c871fa6229'
# bad: [a5fd969993b25e0773a3dcd22bfd07268a3498b9] asn: 0.79.0 -> 0.80.0 (#441400)
git bisect bad a5fd969993b25e0773a3dcd22bfd07268a3498b9
# bad: [12b72810405c8950a48dfe374441b1d912fec176] {darwin.*,overrideSDK}: convert compatibility stubs to throws (#429387)
git bisect bad 12b72810405c8950a48dfe374441b1d912fec176
# good: [e2d468495c5bbb2660a727fd021c6bc401180b22] firefox-esr: migrate to 140 ESR (#430656)
git bisect good e2d468495c5bbb2660a727fd021c6bc401180b22
# bad: [c4b29de3f739e900f61db13dd51ae0e9853db8bb] velocity: 3.4.0-unstable-2025-06-11 -> 3.4.0-unstable-2025-08-02 (#419229)
git bisect bad c4b29de3f739e900f61db13dd51ae0e9853db8bb
# good: [c99fdd2783089e067b8737b03342728256c04292] python3Packages.sipsimple: init at 5.3.3.2 (#428896)
git bisect good c99fdd2783089e067b8737b03342728256c04292
# bad: [691a23d6e590abf3bba30cf09935de494b4ce005] bngblaster: 0.9.22 -> 0.9.23 (#431771)
git bisect bad 691a23d6e590abf3bba30cf09935de494b4ce005
# bad: [6ed440b796a4bff339c2219d998a698bf73189f1] phpExtensions.apcu: 5.1.24 -> 5.1.26 (#431529)
git bisect bad 6ed440b796a4bff339c2219d998a698bf73189f1
# good: [8ebaa7c67824f6e40f7d1fe7f9b80720a09e7e21] jetbrains: 2025.1.4 -> 2025.2.1 (#431245)
git bisect good 8ebaa7c67824f6e40f7d1fe7f9b80720a09e7e21
# skip: [4cb770c227fe04825f286ae6b44319837b306187] python313Packages.google-cloud-network-connectivity: 2.8.1 -> 2.9.0 (#430755)
git bisect skip 4cb770c227fe04825f286ae6b44319837b306187
# bad: [14e912f44d2386eced9ca7d53d6c7d5d480402b4] mesa: re-disable Intel RT on 32-bit targets
git bisect bad 14e912f44d2386eced9ca7d53d6c7d5d480402b4
# good: [76c3c8fbecba310f55c1bf142ab25c4f8718893c] python313Packages.boto3-stubs: 1.40.0 -> 1.40.3
git bisect good 76c3c8fbecba310f55c1bf142ab25c4f8718893c
# skip: [d27caf3f2a047fe18610a16d9e5f262601c08ba0] python3Packages.pydruid: 0.6.5 -> 0.6.8 (#431130)
git bisect skip d27caf3f2a047fe18610a16d9e5f262601c08ba0
# good: [50e2b34ef0bf14f9288238effdebe7150806d096] gildas: 20250701_b -> 20250801_a (#431403)
git bisect good 50e2b34ef0bf14f9288238effdebe7150806d096
# skip: [723d38e6849badf547e0de4f1a55c9582fc98b2a] cargo-codspeed: 3.0.2 -> 3.0.5 (#431213)
git bisect skip 723d38e6849badf547e0de4f1a55c9582fc98b2a
# good: [d37cf5ae5bb3029b9f7f377b61acf95dba358fbe] terraform-providers.google: 6.45.0 -> 6.46.0
git bisect good d37cf5ae5bb3029b9f7f377b61acf95dba358fbe
# skip: [f58c174eb95e867781d6683e886d9efcb2602452] python312Packages.mypy-boto3-*: updates (#431521)
git bisect skip f58c174eb95e867781d6683e886d9efcb2602452
# good: [cb5b57b7115a26af43a00e53510fddeb5a1eec61] python3Packages.voip-utils: 0.3.3 -> 0.3.4
git bisect good cb5b57b7115a26af43a00e53510fddeb5a1eec61
# skip: [018675c94f1521e278e2a90f62b1f63276a47c8a] julec: 0.1.5 -> 0.1.6 (#431434)
git bisect skip 018675c94f1521e278e2a90f62b1f63276a47c8a
# good: [599ddd2b79331c1e6153e1659bdaab65d62c4c82] xorgserver.xf86videovmware: drop XA support
git bisect good 599ddd2b79331c1e6153e1659bdaab65d62c4c82
# skip: [737049ee454692930fb580a614a36e8523bfe704] positron-bin: 2025.07.0-204 -> 2025.08.0-130 (#431118)
git bisect skip 737049ee454692930fb580a614a36e8523bfe704
# bad: [7ce0aff3713917f58de6025a19de17a77a0d84d4] mesa: 25.1.7 -> 25.2.0
git bisect bad 7ce0aff3713917f58de6025a19de17a77a0d84d4
# first bad commit: [7ce0aff3713917f58de6025a19de17a77a0d84d4] mesa: 25.1.7 -> 25.2.0
```
Tomorrow, I'll try to make a wrapper around DaVinci to start it with that specific mesa version, so I don't have to pin my system's mesa to that older version. I want only DaVinci to use the older mesa version. I thought about making it a bash script that overwrites LD_LIBRARY_PATH and LIBGL_DRIVERS_PATH before starting DaVinci. Or just overwrite the pkg and add the specific mesa version to the FHS's targetPkgs. Hope this works.

Also, seems that **it's not just NixOS**. Arch has the same problem: https://aur.archlinux.org/packages/davinci-resolve-studio?o=130&O=20&all_deps=1#comment-1037526. And CachyOS: https://github.com/CachyOS/distribution/issues/242

**And there's already an issue in upstream mesa**: https://gitlab.freedesktop.org/mesa/mesa/-/issues/14090

And uhm.. How to deal with a higher than average electricity bill this month? /s
