From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nextcloud: override.config.php still garbage collected
Date: Sat, 24 Jan 2026 13:14:14 +0000
Message-ID: <471903.c3794610380@nixpkgs.nixlore.dev>
In-Reply-To: <471903@nixpkgs.nixlore.dev>
References: <471903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471903#issuecomment-3794610380
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update went well, and it updated the configuration file it points to.

```
root@srtoffee /m/n/config# ll
total 6
-rw-r----- 1 nextcloud nextcloud 2333 Jan 24 13:09 config.php
-rw-r--r-- 1 nextcloud nextcloud    2 Nov  1 10:27 mimetypemapping.json
lrwxrwxrwx 1 root      root        64 Jan 24 13:09 override.config.php -> /nix/store/i27zsd8x345nqmfsk6ddhscdmxczmz00-nextcloud-config.php
root@srtoffee /m/n/config# systemd-tmpfiles --create
root@srtoffee /m/n/config# ll
total 6
-rw-r----- 1 nextcloud nextcloud 2333 Jan 24 13:09 config.php
-rw-r--r-- 1 nextcloud nextcloud    2 Nov  1 10:27 mimetypemapping.json
lrwxrwxrwx 1 root      root        64 Jan 24 13:09 override.config.php -> /nix/store/i27zsd8x345nqmfsk6ddhscdmxczmz00-nextcloud-config.php
```

I'm lost for why it happens, and only sometimes...
