From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic: use fusermount3
Date: Mon, 07 Dec 2026 13:59:15 +0000
Message-ID: <597562.rc4826378176@nixpkgs.nixlore.dev>
In-Reply-To: <597562.patch.4d8a4a21a091@nixpkgs.nixlore.dev>
References: <597562@nixpkgs.nixlore.dev> <597562.patch.4d8a4a21a091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597562#discussion_r4826378176
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/restic/package.nix b/pkgs/by-name/re/restic/package.nix
> @@ -54,6 +54,11 @@ buildGoModule (finalAttrs: {
>      rm cmd/restic/cmd_mount_integration_test.go
>    '';
>  
> +  postConfigure = ''
> +    substituteInPlace vendor/github.com/anacrolix/fuse/mount_linux.go \
> +      --replace-fail '"fusermount"' '"fusermount3"'
> +  '';
> +

There is one more place where `fusermount` is called and another mention in an error message check:

```suggestion
  postConfigure = ''
    substituteInPlace vendor/github.com/anacrolix/fuse/mount_linux.go \
                      vendor/github.com/anacrolix/fuse/unmount_linux.go \
      --replace-fail '"fusermount"' '"fusermount3"'
    substituteInPlace vendor/github.com/anacrolix/fuse/mount_linux.go \
      --replace-fail '`fusermount: ' '`fusermount3: '
  '';
```

So mounting with `fusermount3` works with this patch, but unmounting currently not:

```
repository 615b1317 opened (version 2, compression level auto)
found 1 old cache directories in /root/.cache/restic, run `restic cache --cleanup` to remove them
[0:14] 100.00%  4080 / 4080 index files loaded
Loading snapshots...
Now serving the repository at /mnt/restic
Use another terminal or tool to browse the contents of this folder.
When finished, quit with Ctrl-c here or umount the mountpoint.
signal interrupt received, cleaning up
unable to umount (maybe already umounted or still in use?): exec: "fusermount": executable file not found in $PATH
```
