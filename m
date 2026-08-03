From: "vitto4" <vitto4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scholarsome: init at 1.2.0-unstable-2024-07-24, nixos/scholarsome: init
Date: Mon, 03 Aug 2026 17:51:26 +0000
Message-ID: <544112.c5169879666@nixpkgs.nixlore.dev>
In-Reply-To: <544112@nixpkgs.nixlore.dev>
References: <544112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544112#issuecomment-5169879666
X-GitHub-Login: vitto4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just resolved the merge conflict in `rl-2611.section.md`

Also I see in ofborg that the tests pass on `x86_64-linux` but fail on `aarch64-linux`, not entirely sure why that is :
```
machine # [  290.553255] mysql-start[851]: 2026-08-02 10:14:43 0 [Note] Plugin 'FEEDBACK' is disabled.
machine # [  290.566335] mysql-start[851]: 2026-08-02 10:14:43 0 [Note] Plugin 'wsrep-provider' is disabled.
machine # [  290.879475] mysql-start[851]: 2026-08-02 10:14:44 0 [Note] InnoDB: Buffer pool(s) load completed at 260802 10:14:44
machine: Guest root shell did not produce any data yet...
machine:   To debug, enter the VM and run 'systemctl status backdoor.service'.
cleanup
kill QemuMachine (pid 45)
machine # qemu-system-aarch64: terminating on signal 15 from pid 39 (/nix/store/41m77i1296n33p6liin8ynr6wh3h6b7m-python3-3.14.6/bin/python3.14)
...
       >   File "/nix/store/bbx84f9jdadf82ij5zdirp0mv8bwbfw5-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py", line 1072, in connect
       >     raise RuntimeError("Shell did not start in time")
       > RuntimeError: Shell did not start in time
```

Possibly related to this ?

https://github.com/NixOS/nixpkgs/blob/8034ecdebe12f1fd8bf494558c753c25ddbe646c/nixos/tests/web-apps/pixelfed/standard.nix#L28-L30
