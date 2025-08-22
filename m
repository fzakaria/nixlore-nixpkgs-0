From: "Soveu" <Soveu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nsncd: /var/run/nscd/socket cannot be created
Date: Fri, 22 Aug 2025 18:08:44 +0000
Message-ID: <432251.c3215202177@nixpkgs.nixlore.dev>
In-Reply-To: <432251@nixpkgs.nixlore.dev>
References: <432251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432251#issuecomment-3215202177
X-GitHub-Login: Soveu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nope, renaming `/var/run` and rebooting did not help :( `gdm` and `NetworkManager` are still created there
EDIT: though, I have noticed slightly different permissions on the directory itself
```
[root@gaming:/home/soveu]# ls -la /var/run
total 16
drwx--x--x  4 root root 4096 Aug 22 20:06 .
drwxr-xr-x 12 root root 4096 Aug 22 20:06 ..
drwx--x--x  4 root gdm  4096 Aug 22 20:06 gdm
drwxr-xr-x  4 root root 4096 Aug 22 20:06 NetworkManager

[root@gaming:/home/soveu]# ls -la /var/run.bak/
total 16
drwxr-xr-x  4 root root 4096 Aug  9 12:18 .
drwxr-xr-x 12 root root 4096 Aug 22 20:06 ..
drwx--x--x  4 root gdm  4096 Aug 22 19:25 gdm
drwxr-xr-x  4 root root 4096 Aug 22 19:26 NetworkManager
```
