From: "aarontrom" <aarontrom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/snipe-it: Permission denied: '/run/keys/snipe-it/appkey' when setting up snipe-it
Date: Fri, 20 Mar 2026 10:02:03 +0000
Message-ID: <501276.c4096962798@nixpkgs.nixlore.dev>
In-Reply-To: <501276@nixpkgs.nixlore.dev>
References: <501276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501276#issuecomment-4096962798
X-GitHub-Login: aarontrom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

permissions are so that the user snipeit is able to read what's inside the folder `snipeit`:
```
l /run/keys/
insgesamt 0
drwxr-x---  3 root    keys      0 19. Mär 09:46 .
drwxr-xr-x 31 root    root    760 19. Mär 11:30 ..
drwxr-x---  2 snipeit snipeit   0 19. Mär 10:39 snipe-it
```
When I go further:
```
l /run/keys/snipe-it/
insgesamt 4,0K
drwxr-x--- 2 snipeit snipeit  0 19. Mär 10:39 .
drwxr-x--- 3 root    keys     0 19. Mär 09:46 ..
-rw-r----- 1 snipeit snipeit 47 19. Mär 10:39 appkey
```
and to the actual appkey-file:
```
l /run/keys/snipe-it/appkey 
-rw-r----- 1 snipeit snipeit 47 19. Mär 10:39 /run/keys/snipe-it/appkey
```

So I don't get why it throws an permission denied error, when the user `snipeit` should have all necessary permissions to read that file... 
and that systemd-unit `snipe-it-setup.service` is also being executed by the user `snipeit`:
```
ystemctl cat snipe-it-setup.service
# /etc/systemd/system/snipe-it-setup.service -> /nix/store/dab04np6m7fn9w7ikv7nxcjxb2drjvwp-unit-snipe-it-setup.service/snipe-it-setup.service
[Unit]
Before=phpfpm-snipe-it.service
Description=Preparation tasks for snipe-it

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/gv3pdy7glab7aqbnk6v518qh21ryqwbp-glibc-locales-2.42-47/lib/locale/locale-archive"
Environment="PATH=/nix/store/0w29wm5lncynhjrf4q2z4kxhwzh23avv-replace-secret/bin:/nix/store/2yikzcqq4a9y5xzc5n9d2mqrxkhkdmm0-snipe-it/bin:/nix/store/i2vmgx46q9hd3z6rigaiman3wl3i2gc4-coreutils-9.9/bin:/nix/store/16wfacfgap3chf7mcjnd8dwi>
Environment="TZDIR=/nix/store/r29gp232igs3m47s7lfcaalfashd82bf-tzdata-2025c/share/zoneinfo"
ExecStart=/nix/store/i3sch9rf92iw5hm8qfk7lpfxwqjz2r8v-unit-script-snipe-it-setup-start/bin/snipe-it-setup-start 
RemainAfterExit=true
RuntimeDirectory=snipe-it/cache
RuntimeDirectoryMode=0700
Type=oneshot
User=snipeit
WorkingDirectory=/nix/store/9d9x7pl26zb4vf96sqldacq68ansr51k-snipe-it-8.3.6

[Install]
WantedBy=multi-user.target
```
