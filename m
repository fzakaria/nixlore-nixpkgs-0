From: "SymphonySimper" <SymphonySimper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_zed-editor_0.207.4_=E2=86=92_0.208.4?=
Date: Wed, 15 Oct 2025 20:21:20 +0000
Message-ID: <452326.c3408122237@nixpkgs.nixlore.dev>
In-Reply-To: <452326@nixpkgs.nixlore.dev>
References: <452326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452326#issuecomment-3408122237
X-GitHub-Login: SymphonySimper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried that, but it failed during the update. That's why I created this issue.

#### Log
```sh
 nix-shell ./maintainers/scripts/update.nix --argstr package zed-editor --argstr commit true
```
```
Going to be running update for following packages:
 - zed-editor-0.207.4

Press Enter key to continue...

Running update for:
Preparing worktree (new branch 'update-tmp8ttzk1sf')
Updating files: 100% (49251/49251), done.
HEAD is now at 503e919c0cde ddnet: 19.4 -> 19.5 (#452220)
Enqueuing group of 1 packages
 - zed-editor-0.207.4: UPDATING ...
 - zed-editor-0.207.4: ERROR

--- SHOWING ERROR LOG FOR zed-editor-0.207.4 ----------------------

Traceback (most recent call last):
  File "/nix/store/ydl85jvifpzxnx5apca6y2f1yvr5x3b0-nix-update-1.13.1/bin/.nix-update-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/ydl85jvifpzxnx5apca6y2f1yvr5x3b0-nix-update-1.13.1/lib/python3.13/site-packages/nix_update/__init__.py", line 469, in main
    package = update(options)
  File "/nix/store/ydl85jvifpzxnx5apca6y2f1yvr5x3b0-nix-update-1.13.1/lib/python3.13/site-packages/nix_update/update.py", line 232, in update
    update_dependency_hashes(opts, package, update_hash=update_hash)
    ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/ydl85jvifpzxnx5apca6y2f1yvr5x3b0-nix-update-1.13.1/lib/python3.13/site-packages/nix_update/dependency_hashes.py", line 156, in update_dependency_hashes
    updater(opts, package.filename, dep_value)
    ~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/ydl85jvifpzxnx5apca6y2f1yvr5x3b0-nix-update-1.13.1/lib/python3.13/site-packages/nix_update/dependency_hashes.py", line 97, in update_hash_with_prefetch
    target_hash = nix_prefetch(opts, attr_name)
  File "/nix/store/ydl85jvifpzxnx5apca6y2f1yvr5x3b0-nix-update-1.13.1/lib/python3.13/site-packages/nix_update/dependency_hashes.py", line 86, in nix_prefetch
    raise UpdateError(msg)
nix_update.errors.UpdateError: failed to retrieve hash when trying to update zed-editor.cargoDeps.vendorStaging
--- nix stderr (last 20 lines) ---
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file Cargo.lock.rej
error: Cannot build '/nix/store/c57y7vxpxbim8bfwlwsc0ri5kf9vig80-zed-editor-0.208.4-vendor-staging.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/3rkzcm53f70pkv7n50lcaysllh7iqia6-zed-editor-0.208.4-vendor-staging
       Last 10 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/byk52kzq4dsg1c9g8632iapb5ir8g6lq-source
       > source root is source
       > Running phase: patchPhase
       > applying patch /nix/store/jkf3s32xsyyfxni86bs9npmxmz83mmzz-0001-fix-duplicate-reqwest.patch
       > patching file Cargo.lock
       > Reversed (or previously applied) patch detected!  Assume -R? [n]
       > Apply anyway? [n]
       > Skipping patch.
       > 1 out of 1 hunk ignored -- saving rejects to file Cargo.lock.rej
       For full logs, run:
         nix log /nix/store/c57y7vxpxbim8bfwlwsc0ri5kf9vig80-zed-editor-0.208.4-vendor-staging.drv


--- SHOWING ERROR LOG FOR zed-editor-0.207.4 ----------------------
The update script for zed-editor-0.207.4 failed with exit code 1
Deleted branch update-tmp8ttzk1sf (was 503e919c0cde).
```
### `nix log`
```sh
nix log /nix/store/c57y7vxpxbim8bfwlwsc0ri5kf9vig80-zed-editor-0.208.4-vendor-staging.drv
```
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/byk52kzq4dsg1c9g8632iapb5ir8g6lq-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/jkf3s32xsyyfxni86bs9npmxmz83mmzz-0001-fix-duplicate-reqwest.patch
patching file Cargo.lock
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file Cargo.lock.rej
```
