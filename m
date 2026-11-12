From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [release-26.05] python3Packages.social-auth-core: fix build
Date: Thu, 12 Nov 2026 11:23:54 +0000
Message-ID: <587127.c6822253769@nixpkgs.nixlore.dev>
In-Reply-To: <587127@nixpkgs.nixlore.dev>
References: <587127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587127#issuecomment-6822253769
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 587127 --tests`
Commit: `5df29a53715dba90a51fab21adbef29ec7a174d2`

---
### `aarch64-linux`

  ❌ 24 packages failed to build:

- netbox (netbox_4_5)
- netboxPlugins.netbox-napalm-plugin (python313Packages.netbox-napalm-plugin)
- netboxPlugins.netbox-bgp (python313Packages.netbox-bgp)
- netboxPlugins.netbox-floorplan-plugin (python313Packages.netbox-floorplan-plugin)
- netboxPlugins.netbox-topology-views (python313Packages.netbox-topology-views)
- netboxPlugins.netbox-routing (python313Packages.netbox-routing)
- netboxPlugins.netbox-documents (python313Packages.netbox-documents)
- python314Packages.netbox-bgp
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-reorder-rack
- netboxPlugins.netbox-reorder-rack (python313Packages.netbox-reorder-rack)
- python314Packages.netbox-qrcode
- netboxPlugins.netbox-interface-synchronization (python313Packages.netbox-interface-synchronization)
- python314Packages.netbox-documents
- netboxPlugins.netbox-attachments (python313Packages.netbox-attachments)
- python314Packages.netbox-interface-synchronization
- netboxPlugins.netbox-qrcode (python313Packages.netbox-qrcode)
- python314Packages.netbox-routing
- netboxPlugins.netbox-plugin-prometheus-sd (python313Packages.netbox-plugin-prometheus-sd)
- weblate
- netboxPlugins.netbox-contract (python313Packages.netbox-contract)
- peering-manager.tests.peering-manager
- netbox.tests.netbox (netbox_4_5.tests.netbox)
- weblate.tests.weblate

  ✅ 8 packages built:

- python313Packages.djoser
- peering-manager
- python313Packages.social-auth-app-django
- python313Packages.social-auth-core
- python314Packages.social-auth-core
- python314Packages.social-auth-app-django
- python314Packages.djoser
- umap

---

weblate
<pre>FAILED weblate/vcs/tests/test_vcs.py::VCSGitLabTest::test_configure_remote - AssertionError: &#x27;&quot;+refs/heads/branch:refs/remotes/origin/branch&quot;&#x27; != &#x27;+refs...
FAILED weblate/vcs/tests/test_vcs.py::VCSGerritTest::test_configure_remote - AssertionError: &#x27;&quot;+refs/heads/branch:refs/remotes/origin/branch&quot;&#x27; != &#x27;+refs...
FAILED weblate/trans/tests/test_manage.py::RenameTest::test_rename_project - weblate.vcs.base.RepositoryCommandError: fatal: upstream branch &#x27;&quot;refs/head...
FAILED weblate/vcs/tests/test_vcs.py::VCSGerritTest::test_configure_remote_sets_gerrit_fetch - AssertionError: &#x27;&quot;+refs/heads/branch:refs/remotes/gerrit/branch&quot;&#x27; != &#x27;+refs...
FAILED weblate/vcs/tests/test_vcs.py::VCSBitbucketServerTest::test_configure_remote - AssertionError: &#x27;&quot;+refs/heads/branch:refs/remotes/origin/branch&quot;&#x27; != &#x27;+refs...
FAILED weblate/vcs/tests/test_vcs.py::VCSGerritTest::test_push_branch - weblate.vcs.base.RepositoryCommandError: Problem running &#x27;git remote update...
FAILED weblate/vcs/tests/test_vcs.py::VCSGerritTest::test_push_branch_targets_gerrit_review_branch - AssertionError: &#x27;&quot;+refs/heads/review-branch:refs/remotes/gerrit/review-bran...
FAILED weblate/vcs/tests/test_vcs.py::VCSBitbucketCloudTest::test_configure_remote - AssertionError: &#x27;&quot;+refs/heads/branch:refs/remotes/origin/branch&quot;&#x27; != &#x27;+refs...
FAILED weblate/vcs/tests/test_vcs.py::VCSGerritTest::test_push_commit - weblate.vcs.base.RepositoryCommandError: Problem running &#x27;git remote update...
==== 19 failed, 8126 passed, 720 skipped, 35 warnings in 862.38s (0:14:22) =====
stopping postgresql
waiting for server to shut down....2026-11-12 11:20:00.336 UTC [3541] LOG:  received fast shutdown request
2026-11-12 11:20:00.336 UTC [3541] LOG:  aborting any active transactions
2026-11-12 11:20:00.339 UTC [3541] LOG:  background worker &quot;logical replication launcher&quot; (PID 3547) exited with exit code 1
2026-11-12 11:20:00.349 UTC [3542] LOG:  shutting down
2026-11-12 11:20:00.349 UTC [3542] LOG:  checkpoint starting: shutdown immediate
2026-11-12 11:20:00.366 UTC [3542] LOG:  checkpoint complete: wrote 545 buffers (3.3%); 0 WAL file(s) added, 0 removed, 0 recycled; write=0.016 s, sync=0.001 s, total=0.017 s; sync files=236, longest=0.001 s, average=0.000 s; distance=4724 kB, estimate=411614 kB; lsn=0/31DEA6B0, redo lsn=0/31DEA6B0
2026-11-12 11:20:00.437 UTC [3541] LOG:  database system is shut down
 done
server stopped</pre>

peering-manager.tests.peering-manager
<pre>machine # Ran 1092 tests in 46.810s
machine #
machine # FAILED (failures=6, errors=75, skipped=7)
machine # Destroying test database for alias &#x27;default&#x27;...
machine # [  155.208638] postgres[922]: [922] LOG:  checkpoint starting: immediate force wait
machine # [  155.343033] postgres[922]: [922] LOG:  checkpoint complete: wrote 1489 buffers (9.1%); 0 WAL file(s) added, 0 removed, 1 recycled; write=0.045 s, sync=0.077 s, total=0.135 s; sync files=1786, longest=0.001 s, average=0.001 s; distance=25257 kB, estimate=25257 kB; lsn=0/2DAB478, redo lsn=0/2DAB420
machine # [  156.677408] sudo[1367]: pam_unix(sudo:session): session closed for user peering-manager
machine: output: Found 1092 test(s).
System check identified no issues (0 silenced).

!!! Test &quot;checks succeed&quot; failed with error: &quot;command `cd /nix/store/gz54p3f18m245c8xw69pjhhw0gd5adhd-peering-manager-1.10.4/opt/peering-manager ; peering-manager-manage test --no-input` failed (exit code 1)&quot;
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 19, in &lt;module&gt;
!!!     machine.succeed(
!!!
!!! RequestedAssertionFailed: command `cd /nix/store/gz54p3f18m245c8xw69pjhhw0gd5adhd-peering-manager-1.10.4/opt/peering-manager ; peering-manager-manage test --no-input` failed (exit code 1)
cleanup
kill QemuMachine (pid 12)
machine # qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/vilynzly1pyhawy04ljmrp7n9ffr24qy-python3-3.13.17/bin/python3.13)
(finished: cleanup, in 0.20 seconds)</pre>
