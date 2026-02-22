From: "mayjs" <mayjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecryptfs: drop
Date: Sun, 22 Feb 2026 11:47:27 +0000
Message-ID: <479934.c3940776896@nixpkgs.nixlore.dev>
In-Reply-To: <479934@nixpkgs.nixlore.dev>
References: <479934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479934#issuecomment-3940776896
X-GitHub-Login: mayjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll include my "quick migration to fscrypt guide" here in case it helps someone:
> 
>     1. Install fscrypt & pam_fscrypt (just `pam.enableFscrypt = true;` really)
> 
>     2. It should have been already when you were using ecryptfs, but make sure your password in `/etc/shadow` is hashed with a strong algorithm like yescrypt or argonid2 with many rounds (`loginDefs.settings.ENCRYPT_METHOD = "YESCRYPT"; loginDefs.settings.YESCRYPT_COST_FACTOR = "11";` and change your password. Need to check this actually works.)
> 
>     3. `sudo tune2fs -O encrypt /dev/...partition...`
> 
>     4. `sudo fscrypt setup`
> 
>     5. `sudo mkdir /home/$USER.future && sudo chown $USER:$USER /home/$USER.future && sudo chmod 700 /home/$USER.future`
> 
>     6. `sudo fscrypt encrypt /home/$USER.future --user=$USER`
> 
>     7. Close any and all apps which could prevent files from being moved such as browsers etc.
> 
>     8. `shopt -s dotglob`
> 
>     9. `mv -v /home/$USER/* /home/$USER.future # Reencrypts everything DESTRUCTIVELY.. Consider cp -av if you have the space`
> 
>     10. `shopt -u dotglob  # Undo 8..`
> 
>     11. Log off, log in as root, pkill -u $USER, `mv -v /home/$USER /home/$USER.past && mv -v /home/$USER.future /home/$USER` (make sure to replace `$USER` since you are now root)
> 
>     12. Log back in, `rm -rvf /home/$USER.past`
> 
> 
> Help the next person by commenting back here with any tweaks that you needed.

Just followed this procedure for my migration. Two notes:
1. I had to use `rsync` with the `--remove-source-files` option instead of `mv`. Apparently, `mv` only removes the files at the origin location once all files have been transferred.
2. In case you have any mountpoints in your homedirectory, make sure to unmount them first.

Apart from that, the procedure worked fine.
