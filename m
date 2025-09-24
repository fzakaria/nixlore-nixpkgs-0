From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-boot: atomically update copied destination files
Date: Wed, 24 Sep 2025 08:37:49 +0000
Message-ID: <444960.rc2374991842@nixpkgs.nixlore.dev>
In-Reply-To: <444960.patch.85c7452e8043@nixpkgs.nixlore.dev>
References: <444960@nixpkgs.nixlore.dev> <444960.patch.85c7452e8043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444960#discussion_r2374991842
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -64,7 +65,10 @@ class SystemIdentifier(NamedTuple):
>  
>  def copy_if_not_exists(source: Path, dest: Path) -> None:
>      if not dest.exists():
> -        shutil.copyfile(source, dest)
> +        tmpfd, tmppath = tempfile.mkstemp(dir=dest.parent, prefix=dest.name, suffix='.tmp.')
> +        shutil.copyfile(source, tmppath)
> +        os.fsync(tmpfd)
> +        shutil.move(tmppath, dest)

I think this can still race against another invocation of `systemd-boot-builder.py` and cause a weird error:

```
        shutil.copyfile(source, tmppath)
        os.fsync(tmpfd)
# Another systemd-boot-builder.py removes tmppath
        shutil.move(tmppath, dest) # Fails
```

However, this should still be *safe*, assuming that `tmppath` is always unique. Do you think this is worth handling?
