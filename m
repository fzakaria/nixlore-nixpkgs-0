From: "rharish101" <rharish101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: Connection to the local host terminated.
Date: Thu, 26 Feb 2026 21:32:40 +0000
Message-ID: <493934.c3969353861@nixpkgs.nixlore.dev>
In-Reply-To: <493934@nixpkgs.nixlore.dev>
References: <493934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493934#issuecomment-3969353861
X-GitHub-Login: rharish101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, I noticed that running `sudo systemd-run -M caddy-wg-client /usr/bin/env` shows up properly in the journals, without any PAM/login errors:
```
Feb 26 22:31:54 caddy-wg-client systemd[1]: Started [systemd-run] /usr/bin/env.
Feb 26 22:31:54 caddy-wg-client env[387]: LANG=en_US.UTF-8
Feb 26 22:31:54 caddy-wg-client env[387]: PATH=/nix/store/amiag8i02jrfnibw4rivxniz6qk06vh4-e2fsprogs-1.47.3-bin/bin:/nix/store/3yq6pafzq9v97jldf5yrpg59bm6xzhnh-dosfstools-4.2/bin:/nix/store/fvrgm2qclcbl2fp1gj6x43llbkcbq9b1-util-linux-minimal-2.41.3-bin/bin:/nix/store/wxyn8d3m8g4fnn6xazinjwhzhzdg6wib-systemd-2>
Feb 26 22:31:54 caddy-wg-client env[387]: USER=root
Feb 26 22:31:54 caddy-wg-client env[387]: INVOCATION_ID=386d83fbdbaa45dc9bef5e74f2a8a6f1
Feb 26 22:31:54 caddy-wg-client env[387]: JOURNAL_STREAM=9:164575
Feb 26 22:31:54 caddy-wg-client env[387]: SYSTEMD_EXEC_PID=387
Feb 26 22:31:54 caddy-wg-client env[387]: MEMORY_PRESSURE_WATCH=/sys/fs/cgroup/system.slice/run-p37861-i37862.service/memory.pressure
Feb 26 22:31:54 caddy-wg-client env[387]: MEMORY_PRESSURE_WRITE=c29tZSAyMDAwMDAgMjAwMDAwMAA=
Feb 26 22:31:54 caddy-wg-client systemd[1]: run-p37861-i37862.service: Deactivated successfully.
```
