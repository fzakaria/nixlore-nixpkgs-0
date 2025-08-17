From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/make-btrfs-fs: replace fakeroot with unshare
Date: Sun, 17 Aug 2025 01:22:31 +0000
Message-ID: <434122.c3194029057@nixpkgs.nixlore.dev>
In-Reply-To: <434122@nixpkgs.nixlore.dev>
References: <434122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434122#issuecomment-3194029057
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be nice to know why the repart image builder doesn't seem to have this problem. Presumably it's somehow due to its combined use of `unshare --map-root-user` and `fakeroot`, but how does that work?

I do not think that it is due to the combined use of `unshare` and `fakeroot`, `unshare` alone is sufficient for the files in the resulting image to be owned by root.

When I run the following commands and inspect the resulting images, only the one created with `unshare` shows files in `$ROOT_DIR` owned by root. The image created with `fakeroot` shows files owned by UID 1000.

``` bash
fakeroot mkfs.btrfs --rootdir "$ROOT_DIR" "$FAKE_ROOT_IMG"
unshare --map-root-user mkfs.btrfs --rootdir "$ROOT_DIR" "$UNSHARE_IMG"
```

The behaviour appears to have changed with `btrfs-progs` version 6.10.1. Prior to that version, `fakeroot` did result in root-owned files in the image.

It seems that `fakeroot`'s method of faking UID 0 is no longer picked up by btrfs-progs, whereas `unshare`'s method is.
