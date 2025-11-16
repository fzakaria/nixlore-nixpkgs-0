From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests/ringboard: make more resistant against race condition
Date: Sun, 16 Nov 2025 10:32:52 +0000
Message-ID: <462163.r3470036390@nixpkgs.nixlore.dev>
In-Reply-To: <462163@nixpkgs.nixlore.dev>
References: <462163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462163#pullrequestreview-3470036390
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks.
That seems to work just fine.

```
vm-test-run-ringboard> machine # [   26.265232] systemd[967]: Startup finished in 1.244s.
vm-test-run-ringboard> machine # [   26.290586] su[1038]: pam_unix(su:session): session opened for user alice(uid=1000) by (uid=0)
vm-test-run-ringboard> machine # [   26.511663] su[1038]: pam_unix(su:session): session closed for user alice
vm-test-run-ringboard> machine # [   26.633311] su[1055]: Successful su for alice by root
vm-test-run-ringboard> machine # [   26.669801] su[1055]: pam_unix(su:session): session opened for user alice(uid=1000) by (uid=0)
vm-test-run-ringboard> machine # [   26.716707] systemd[967]: Created slice User Core Session Slice.
vm-test-run-ringboard> machine # [   26.729779] systemd[967]: Created slice Ringboard clipboard services.
vm-test-run-ringboard> machine # [   26.734427] systemd[967]: Reached target Current graphical user session.
vm-test-run-ringboard> machine # [   26.738902] systemd[967]: Reached target Fake graphical-session target for non-systemd-aware sessions.
vm-test-run-ringboard> machine # [   26.757332] systemd[967]: Starting Ringboard server...
vm-test-run-ringboard> machine # [   26.845724] su[1055]: pam_unix(su:session): session closed for user alice
vm-test-run-ringboard> machine # [   26.862795] ringboard-server[1062]: [INFO  ringboard_server] Starting Ringboard server v0.12.2.
vm-test-run-ringboard> machine # [   26.867845] ringboard-server[1062]: [INFO  ringboard_server] Using database in "/home/alice/.local/share/clipboard-history".
vm-test-run-ringboard> machine # [   26.873720] ringboard-server[1062]: [INFO  ringboard_server] Acquired server lock.
vm-test-run-ringboard> machine # [   26.877923] ringboard-server[1062]: [INFO  ringboard_server::reactor] Server event loop started.
vm-test-run-ringboard> machine # [   26.883648] systemd[967]: Started Ringboard server.
vm-test-run-ringboard> machine # [   26.897910] systemd[967]: Starting Ringboard clipboard listener...
vm-test-run-ringboard> machine # [   26.945407] systemd[967]: Started Ringboard clipboard listener.
vm-test-run-ringboard> machine # [   26.992375] ringboard-listener-start[1066]: [INFO  ringboard_x11] Starting Ringboard X11 clipboard listener v0.12.2.
vm-test-run-ringboard> machine # [   26.996659] ringboard-listener-start[1066]: [INFO  ringboard_x11] Using configuration V1 { auto_paste: true, fast_path_optimizations: true }
vm-test-run-ringboard> machine # [   27.002511] ringboard-server[1062]: [INFO  ringboard_server::reactor] Client 0 connected.
vm-test-run-ringboard> machine # [   27.013368] ringboard-listener-start[1066]: [INFO  clipboard_history_watcher_utils::deduplication] Loading the previous 0 entries in Favorites ring for duplicate detection.
vm-test-run-ringboard> machine # [   27.021235] ringboard-listener-start[1066]: [INFO  clipboard_history_watcher_utils::deduplication] Loading the previous 0 entries in Main ring for duplicate detection.
vm-test-run-ringboard> machine # [   27.027429] ringboard-listener-start[1066]: [INFO  ringboard_x11] Starting event loop.
vm-test-run-ringboard> machine # [   27.365732] systemd[967]: Starting D-Bus User Message Bus...
vm-test-run-ringboard> machine # [   27.469441] systemd[967]: Started D-Bus User Message Bus.
vm-test-run-ringboard> machine # [   27.987501] su[1078]: Successful su for alice by root
vm-test-run-ringboard> machine # [   28.027581] su[1078]: pam_unix(su:session): session opened for user alice(uid=1000) by (uid=0)
vm-test-run-ringboard> machine # [   28.232329] su[1078]: pam_unix(su:session): session closed for user alice
vm-test-run-ringboard> machine: (finished: waiting for unit ringboard-server.service with user alice, in 2.22 seconds)
vm-test-run-ringboard> machine: waiting for unit ringboard-listener.service with user alice
vm-test-run-ringboard> machine # [   28.377545] su[1086]: Successful su for alice by root
vm-test-run-ringboard> machine # [   28.415420] su[1086]: pam_unix(su:session): session opened for user alice(uid=1000) by (uid=0)
vm-test-run-ringboard> machine # [   28.622988] su[1086]: pam_unix(su:session): session closed for user alice
vm-test-run-ringboard> machine: (finished: waiting for unit ringboard-listener.service with user alice, in 0.39 seconds)
vm-test-run-ringboard> (finished: subtest: Wait for service startup, in 31.47 seconds)
vm-test-run-ringboard> subtest: Ensure clipboard is monitored
vm-test-run-ringboard> machine: sending keys 'Hello world!'
vm-test-run-ringboard> Checking polling condition 'Check that gedit is running and visible to the user'
vm-test-run-ringboard> (not called yet)
vm-test-run-ringboard> machine: waiting for my_document to appear on screen
vm-test-run-ringboard> machine: (finished: waiting for my_document to appear on screen, in 24.26 seconds)
vm-test-run-ringboard> Polling condition succeeded: Check that gedit is running and visible to the user
vm-test-run-ringboard> (finished: Checking polling condition 'Check that gedit is running and visible to the user', in 24.26 seconds)
vm-test-run-ringboard> machine: (finished: sending keys 'Hello world!', in 25.47 seconds)
vm-test-run-ringboard> machine: must succeed: sleep 1
vm-test-run-ringboard> machine: (finished: must succeed: sleep 1, in 1.08 seconds)
vm-test-run-ringboard> machine: sending key 'ctrl-a'
vm-test-run-ringboard> Checking polling condition 'Check that gedit is running and visible to the user'
vm-test-run-ringboard> Time since last: 2.29s
vm-test-run-ringboard> machine: waiting for my_document to appear on screen
vm-test-run-ringboard> machine: (finished: waiting for my_document to appear on screen, in 11.96 seconds)
vm-test-run-ringboard> Polling condition succeeded: Check that gedit is running and visible to the user
vm-test-run-ringboard> (finished: Checking polling condition 'Check that gedit is running and visible to the user', in 11.96 seconds)
vm-test-run-ringboard> machine: (finished: sending key 'ctrl-a', in 11.97 seconds)
vm-test-run-ringboard> machine: must succeed: sleep 1
vm-test-run-ringboard> machine: (finished: must succeed: sleep 1, in 1.08 seconds)
vm-test-run-ringboard> machine: sending key 'ctrl-c'
vm-test-run-ringboard> machine: (finished: sending key 'ctrl-c', in 0.01 seconds)
vm-test-run-ringboard> machine: waiting for success: su - 'alice' -c 'journalctl --user -u ringboard-listener.service --grep 'Small selection transfer complete''
vm-test-run-ringboard> machine # [   68.251096] ringboard-listener-start[1066]: [INFO  ringboard_x11] Selection notification received.
vm-test-run-ringboard> machine # [   68.261629] ringboard-listener-start[1066]: [INFO  ringboard_x11] Small selection transfer complete.
vm-test-run-ringboard> machine # [   68.268732] ringboard-server[1062]: [INFO  ringboard_server::requests] Processing request: Add { to: Main, mime_type: "" }
vm-test-run-ringboard> machine # [   68.273898] ringboard-server[1062]: [INFO  ringboard_server::requests] Replying: 1@Success { id: 4294967296 }
vm-test-run-ringboard> machine # [   68.365270] su[1107]: Successful su for alice by root
vm-test-run-ringboard> machine # [   68.397375] su[1107]: pam_unix(su:session): session opened for user alice(uid=1000) by (uid=0)
vm-test-run-ringboard> machine # [   68.509231] su[1107]: pam_unix(su:session): session closed for user alice
vm-test-run-ringboard> machine: (finished: waiting for success: su - 'alice' -c 'journalctl --user -u ringboard-listener.service --grep 'Small selection transfer complete'', in 0.28 seconds)
vm-test-run-ringboard> machine: must succeed: su - 'alice' -c 'ringboard search Hello | grep world!'
vm-test-run-ringboard> machine # [   68.599648] su[1110]: Successful su for alice by root
vm-test-run-ringboard> machine # [   68.629805] su[1110]: pam_unix(su:session): session opened for user alice(uid=1000) by (uid=0)
vm-test-run-ringboard> machine # [   68.754946] su[1110]: pam_unix(su:session): session closed for user alice
vm-test-run-ringboard> machine: (finished: must succeed: su - 'alice' -c 'ringboard search Hello | grep world!', in 0.24 seconds)
vm-test-run-ringboard> (finished: subtest: Ensure clipboard is monitored, in 40.12 seconds)
vm-test-run-ringboard> (finished: run the VM test script, in 71.59 seconds)
vm-test-run-ringboard> test script finished in 71.73s
vm-test-run-ringboard> cleanup
vm-test-run-ringboard> kill machine (pid 9)
vm-test-run-ringboard> qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9/bin/python3.13)
vm-test-run-ringboard> kill vlan (pid 7)
vm-test-run-ringboard> (finished: cleanup, in 0.02 seconds)
```

Reviewed-by: magnetophon <magnetophon@users.noreply.github.com>
