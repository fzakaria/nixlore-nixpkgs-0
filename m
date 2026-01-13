From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nextcloud: override.config.php still garbage collected
Date: Tue, 13 Jan 2026 08:40:53 +0000
Message-ID: <471903.c3742876552@nixpkgs.nixlore.dev>
In-Reply-To: <471903@nixpkgs.nixlore.dev>
References: <471903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471903#issuecomment-3742876552
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll check the reboot thing. Everything stopped working today, and I haven't updated my server AFAIK and it got GC'ed again.

I'll try to check some more things when I get home.

1. Update -> check file
2. Reboot -> same file?
3. systemd-tmpfiles --create -> same file??

```
root@srtoffee /m/n/config# ls -al
total 15
drwxr-x--- 2 nextcloud nextcloud    5 Dec 27 21:33 .
drwxr-xr-x 4 nextcloud nextcloud    4 Mar 27  2022 ..
-rw-r----- 1 nextcloud nextcloud 2333 Jan  5 18:17 config.php
-rw-r--r-- 1 nextcloud nextcloud    2 Nov  1 10:27 mimetypemapping.json
lrwxrwxrwx 1 root      root        64 Dec 27 21:33 override.config.php -> /nix/store/mfa98rrbcir9jdjynpxnvd5i54mm9y0s-nextcloud-config.php
root@srtoffee /m/n/config# cat /nix/store/mfa98rrbcir9jdjynpxnvd5i54mm9y0s-nextcloud-config.php
cat: /nix/store/mfa98rrbcir9jdjynpxnvd5i54mm9y0s-nextcloud-config.php: No such file or directory
root@srtoffee /m/n/config [1]# systemd-tmpfiles --create
root@srtoffee /m/n/config# ls -al
total 15
drwxr-x--- 2 nextcloud nextcloud    5 Jan 13 08:39 .
drwxr-xr-x 4 nextcloud nextcloud    4 Mar 27  2022 ..
-rw-r----- 1 nextcloud nextcloud 2333 Jan  5 18:17 config.php
-rw-r--r-- 1 nextcloud nextcloud    2 Nov  1 10:27 mimetypemapping.json
lrwxrwxrwx 1 root      root        64 Jan 13 08:39 override.config.php -> /nix/store/k8al5x0k6pmyxz1pb1alifvqi6jcxczy-nextcloud-config.php
root@srtoffee /m/n/config# uptime
 08:39:33  up 58 days 14:28,  1 user,  load average: 0,44, 0,84, 0,66
```
