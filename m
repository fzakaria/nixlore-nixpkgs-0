From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nextcloud: override.config.php still garbage collected
Date: Sat, 27 Dec 2025 21:37:20 +0000
Message-ID: <471903.c3694240399@nixpkgs.nixlore.dev>
In-Reply-To: <471903@nixpkgs.nixlore.dev>
References: <471903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471903#issuecomment-3694240399
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`home` is only used for the apps etc. the actual config is in `datadir`, ie. `/media/nextcloud` (`/config/override.config.php`). And that's mounted at boot, so impermanence shouldn't have any effect in that regard.

I just updated my server, and the override file seemed to be updated correctly. I have no clue when it ISN'T updated correctly however. It's kind of hard to spot/debug :/

```
root@srtoffee /m/n/config# ll
total 6
-rw-r----- 1 nextcloud nextcloud 2333 Dec 18 06:20 config.php
-rw-r--r-- 1 nextcloud nextcloud    2 Nov  1 10:27 mimetypemapping.json
lrwxrwxrwx 1 root      root        64 Dec 18 06:20 override.config.php -> /nix/store/b24bbp4xyrbfhq2rybyak455nj0f9sc7-nextcloud-config.php
root@srtoffee /m/n/config# ll
total 6
-rw-r----- 1 nextcloud nextcloud 2333 Dec 27 21:33 config.php
-rw-r--r-- 1 nextcloud nextcloud    2 Nov  1 10:27 mimetypemapping.json
lrwxrwxrwx 1 root      root        64 Dec 27 21:33 override.config.php -> /nix/store/mfa98rrbcir9jdjynpxnvd5i54mm9y0s-nextcloud-config.php
```
