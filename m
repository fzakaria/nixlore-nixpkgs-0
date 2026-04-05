From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-boot: Failed to install bootloader if /boot/loader/random-seed does not exist
Date: Sun, 05 Apr 2026 22:00:58 +0000
Message-ID: <461676.c4189597922@nixpkgs.nixlore.dev>
In-Reply-To: <461676@nixpkgs.nixlore.dev>
References: <461676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461676#issuecomment-4189597922
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am getting an error that looks very suspiciously the same.
```
$ sudo nixos-rebuild switch --flake .
warning: Git tree '/home/brian/tree/personal/nix-deploys' is dirty
building the system configuration...
warning: Git tree '/home/brian/tree/personal/nix-deploys' is dirty
Failed to read EFI boot order: Invalid argument
Traceback (most recent call last):
  File "/nix/store/3agn0az4d0mihsbywh3r675rlxg2w20d-systemd-boot/bin/systemd-boot", line 452, in <module>
    main()
    ~~~~^^
  File "/nix/store/3agn0az4d0mihsbywh3r675rlxg2w20d-systemd-boot/bin/systemd-boot", line 435, in main
    install_bootloader(args)
    ~~~~~~~~~~~~~~~~~~^^^^^^
  File "/nix/store/3agn0az4d0mihsbywh3r675rlxg2w20d-systemd-boot/bin/systemd-boot", line 339, in install_bootloader
    installed_out = run(
                    ~~~^
        [f"{SYSTEMD}/bin/bootctl", f"--esp-path={EFI_SYS_MOUNT_POINT}", "status"],
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        stdout=subprocess.PIPE,
        ^^^^^^^^^^^^^^^^^^^^^^^
    ).stdout
    ^
  File "/nix/store/3agn0az4d0mihsbywh3r675rlxg2w20d-systemd-boot/bin/systemd-boot", line 58, in run
    return subprocess.run(cmd, check=True, text=True, stdout=stdout)
           ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/44rn0p64x92bnnh7cwn6x6ybvflybmvz-python3-3.13.12/lib/python3.13/subprocess.py", line 577, in run
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command '['/nix/store/bigkpra9jw48fip69q4wndsf4kb3d2w9-systemd-258.3/bin/bootctl', '--esp-path=/boot', 'status']' returned non-zero exit status 1.
activating the configuration...
[agenix] creating new generation in /run/agenix.d/4
[agenix] decrypting secrets...
decrypting '/nix/store/2vjsgfc76lsh26wmi3yc7qwz3xyzlakf-backup_de1292.age' to '/run/agenix.d/4/backup_de1292'...
decrypting '/nix/store/ryhjyz9adsysp7a3cv3ixs30rii2a00c-brian_minion.age' to '/run/agenix.d/4/brian_minion'...
decrypting '/nix/store/7agm8iyb50kckv10w82q4qhbjdzc59kp-brian_password.age' to '/run/agenix.d/4/brian_password'...
decrypting '/nix/store/9iinh2hwi7xly0gy63ybxmjfhg99iynx-root_password.age' to '/run/agenix.d/4/root_password'...
[agenix] symlinking new secrets to /run/agenix (generation 4)...
[agenix] removing old secrets (generation 3)...
[agenix] chowning...
setting up /etc...
reloading user units for brian...
restarting sysinit-reactivation.target
the following new units were started: NetworkManager-dispatcher.service
Done. The new configuration is /nix/store/c4y0vy5bsfxzyhlxvm06yh0znm2ds63l-nixos-system-miacis-25.11.20260318.fea3b36
```
I think what is risky here is that it looks like everything worked OK, is warning only. But the boot files can be garbage collected, resulting in an unbootable system.

In my case though I have the random-seed file:
```
$ sudo ls -la /boot/loader/random-seed
-rwx------ 1 root root 32 Apr  5 11:56 /boot/loader/random-seed
```
I think this might be connected to hibernation. Although it does not always happen after hibernation.
