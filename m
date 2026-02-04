From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nextcloud: override.config.php still garbage collected
Date: Wed, 04 Feb 2026 11:20:23 +0000
Message-ID: <471903.c3846857041@nixpkgs.nixlore.dev>
In-Reply-To: <471903@nixpkgs.nixlore.dev>
References: <471903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471903#issuecomment-3846857041
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just posting this, to try and keep track of what's happening.

GC'ed, I might have updated to a new configuration? Not sure

```
root@srtoffee /m/n/config [1]# ls -al /run/current-system
lrwxrwxrwx 1 root root 78 Jan 28 06:44 /run/current-system -> /nix/store/yinc987dik3zd20b5i5s9k9qwggil08d-nixos-system-srtoffee-26.05pre-git
root@srtoffee /m/n/config# ll
total 6
-rw-r----- 1 nextcloud nextcloud 2333 Jan 28 06:44 config.php
-rw-r--r-- 1 nextcloud nextcloud    2 Nov  1 10:27 mimetypemapping.json
lrwxrwxrwx 1 root      root        64 Jan 24 13:09 override.config.php -> /nix/store/i27zsd8x345nqmfsk6ddhscdmxczmz00-nextcloud-config.php
root@srtoffee /m/n/config# cat override.config.php
cat: override.config.php: No such file or directory
root@srtoffee ~> uptime
 11:13:40  up 80 days 17:03,  2 users,  load average: 0,53, 0,62, 0,53
```

Updated to newer version

```
root@srtoffee /m/n/config# ls -al /run/current-system
lrwxrwxrwx 1 root root 78 Feb  4 11:16 /run/current-system -> /nix/store/5wfwlrmg91iqnx529agrq00g5zkhh7hx-nixos-system-srtoffee-26.05pre-git
root@srtoffee /m/n/config# ll
total 6
-rw-r----- 1 nextcloud nextcloud 2467 Feb  4 11:16 config.php
-rw-r--r-- 1 nextcloud nextcloud    2 Nov  1 10:27 mimetypemapping.json
lrwxrwxrwx 1 root      root        64 Feb  4 11:16 override.config.php -> /nix/store/3rfbmlxqzqvkzkganiajaf1l6lxy1kyf-nextcloud-config.php
```

I assume I might have updated my server in-between, but when I update it, it still seems to replace the symlink correctly. I have zero clue of when it wouldn't do this.
