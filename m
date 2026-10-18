From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/salt: init
Date: Sun, 18 Oct 2026 01:16:06 +0000
Message-ID: <563103.c6244122963@nixpkgs.nixlore.dev>
In-Reply-To: <563103@nixpkgs.nixlore.dev>
References: <563103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563103#issuecomment-6244122963
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The salt master is printing a backtrace about a missing dependency, but the core functionality seems to be working correctly

Yeah, would probably be good to address that somehow. But doesn't have to be this PR.
```
container-test-run-salt> master: must succeed: salt-key --accept=minion --yes
container-test-run-salt> [WARNING ] unclosed MasterEvent <salt.utils.event.MasterEvent object at 0x7ffff408da90>; call ``destroy()`` or use as a context manager
container-test-run-salt> master: (finished: must succeed: salt-key --accept=minion --yes, in 0.43 seconds)
container-test-run-salt> master: waiting for success: salt minion test.ping
container-test-run-salt> master # [16735.571738] master salt-master[376]: [ERROR   ] Failed to open resource registry while registering minion; resource targeting for this minion will be unavailable.
container-test-run-salt> master # [16735.571738] master salt-master[376]: Traceback (most recent call last):
container-test-run-salt> master # [16735.571738] master salt-master[376]:   File "/nix/store/zyyfhrx4bwx7qd9b67x40c60bgqqrnlb-salt-3008.3/lib/python3.14/site-packages/salt/utils/minions.py", line 357, in update_resource_index
container-test-run-salt> master # [16735.571738] master salt-master[376]:     registry = salt.utils.resource_registry.get_registry(opts)
container-test-run-salt> master # [16735.571738] master salt-master[376]:   File "/nix/store/zyyfhrx4bwx7qd9b67x40c60bgqqrnlb-salt-3008.3/lib/python3.14/site-packages/salt/utils/resource_registry.py", line 1083, in get_registry
container-test-run-salt> master # [16735.571738] master salt-master[376]:     _REGISTRY_SINGLETON = ResourceRegistry(opts)
container-test-run-salt> master # [16735.571738] master salt-master[376]:   File "/nix/store/zyyfhrx4bwx7qd9b67x40c60bgqqrnlb-salt-3008.3/lib/python3.14/site-packages/salt/utils/resource_registry.py", line 641, in __init__
container-test-run-salt> master # [16735.571738] master salt-master[376]:     self._store = store or _ResourceIndexStore(
container-test-run-salt> master # [16735.571738] master salt-master[376]:                            ~~~~~~~~~~~~~~~~~~~^
container-test-run-salt> master # [16735.571738] master salt-master[376]:         index_path,
container-test-run-salt> master # [16735.571738] master salt-master[376]:         ^^^^^^^^^^^
container-test-run-salt> master # [16735.571738] master salt-master[376]:     ...<3 lines>...
container-test-run-salt> master # [16735.571738] master salt-master[376]:         slot_size=opts.get("resource_index_primary_slot_size", DEFAULT_SLOT_SIZE),
container-test-run-salt> master # [16735.571738] master salt-master[376]:         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
container-test-run-salt> master # [16735.571738] master salt-master[376]:     )
container-test-run-salt> master # [16735.571738] master salt-master[376]:     ^
container-test-run-salt> master # [16735.571738] master salt-master[376]:   File "/nix/store/zyyfhrx4bwx7qd9b67x40c60bgqqrnlb-salt-3008.3/lib/python3.14/site-packages/salt/utils/resource_registry.py", line 268, in __init__
container-test-run-salt> master # [16735.571738] master salt-master[376]:     self._primary = salt.utils.mmap_cache.MmapCache(
container-test-run-salt> master # [16735.571738] master salt-master[376]:                     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^
container-test-run-salt> master # [16735.571738] master salt-master[376]:         path,
container-test-run-salt> master # [16735.571738] master salt-master[376]:         ^^^^^
container-test-run-salt> master # [16735.571738] master salt-master[376]:     ...<2 lines>...
container-test-run-salt> master # [16735.571738] master salt-master[376]:         staleness_check_interval=STALENESS_CHECK_INTERVAL,
container-test-run-salt> master # [16735.571738] master salt-master[376]:         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
container-test-run-salt> master # [16735.571738] master salt-master[376]:     )
container-test-run-salt> master # [16735.571738] master salt-master[376]:     ^
container-test-run-salt> master # [16735.571738] master salt-master[376]:   File "/nix/store/zyyfhrx4bwx7qd9b67x40c60bgqqrnlb-salt-3008.3/lib/python3.14/site-packages/salt/utils/mmap_cache.py", line 205, in __init__
container-test-run-salt> master # [16735.571738] master salt-master[376]:     _ensure_xxhash()
container-test-run-salt> master # [16735.571738] master salt-master[376]:     ~~~~~~~~~~~~~~^^
container-test-run-salt> master # [16735.571738] master salt-master[376]:   File "/nix/store/zyyfhrx4bwx7qd9b67x40c60bgqqrnlb-salt-3008.3/lib/python3.14/site-packages/salt/utils/mmap_cache.py", line 49, in _ensure_xxhash
container-test-run-salt> master # [16735.571738] master salt-master[376]:     import xxhash as _xxhash_mod  # pylint: disable=import-outside-toplevel
container-test-run-salt> master # [16735.571738] master salt-master[376]:     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
container-test-run-salt> master # [16735.571738] master salt-master[376]: ModuleNotFoundError: No module named 'xxhash'
container-test-run-salt> ERROR: Minions returned with non-zero exit code
container-test-run-salt> master: (finished: waiting for success: salt minion test.ping, in 17.18 seconds)
container-test-run-salt> minion: must succeed: salt-call state.highstate
container-test-run-salt> minion: (finished: must succeed: salt-call state.highstate, in 2.10 seconds)
container-test-run-salt> minion: must succeed: grep -qx 'Hello from the Salt master!' /root/testfile.txt
container-test-run-salt> minion: (finished: must succeed: grep -qx 'Hello from the Salt master!' /root/testfile.txt, in 0.01 seconds)
container-test-run-salt> (finished: run the VM test script, in 68.47 seconds)
container-test-run-salt> test script finished in 68.49s
container-test-run-salt> cleanup
```
