From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nextcloud: override.config.php still garbage collected
Date: Sat, 24 Jan 2026 12:54:02 +0000
Message-ID: <471903.c3794585712@nixpkgs.nixlore.dev>
In-Reply-To: <471903@nixpkgs.nixlore.dev>
References: <471903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471903#issuecomment-3794585712
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Impermanence has no play in this, since I directly mount my ZFS volume at `/media/nextcloud`, and then point Nextcloud to that directory. So impermanence would do nothing in this case, as it isn't managed by impermanence in any way :)

I'll try bumping my nixpkgs now, and seeing if there is any changes. 

Just putting this here before my update, so I can look at it afterwards as well.

```
root@srtoffee /m/n/config# ll
total 6
-rw-r----- 1 nextcloud nextcloud 2333 Jan 23 20:21 config.php
-rw-r--r-- 1 nextcloud nextcloud    2 Nov  1 10:27 mimetypemapping.json
lrwxrwxrwx 1 root      root        64 Jan 13 20:16 override.config.php -> /nix/store/k8al5x0k6pmyxz1pb1alifvqi6jcxczy-nextcloud-config.php
root@srtoffee /m/n/config# systemd-tmpfiles --create
root@srtoffee /m/n/config# ll
total 6
-rw-r----- 1 nextcloud nextcloud 2333 Jan 23 20:21 config.php
-rw-r--r-- 1 nextcloud nextcloud    2 Nov  1 10:27 mimetypemapping.json
lrwxrwxrwx 1 root      root        64 Jan 13 20:16 override.config.php -> /nix/store/k8al5x0k6pmyxz1pb1alifvqi6jcxczy-nextcloud-config.php
```
