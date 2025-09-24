From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-boot: atomically update copied destination files
Date: Wed, 24 Sep 2025 11:55:08 +0000
Message-ID: <444960.rc2375536371@nixpkgs.nixlore.dev>
In-Reply-To: <444960.rc2374991842@nixpkgs.nixlore.dev>
References: <444960@nixpkgs.nixlore.dev> <444960.rc2374991842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444960#discussion_r2375536371
X-GitHub-Login: lheckemann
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

IMHO, that's obscure enough (especially with the locking behaviour that `switch-to-configuration` has nowadays) that it doesn't need special handling.

Maybe this should (sorry for only coming up with this now) use `os.replace` rather than `shutil.move` though, so we actually have "atomicity or bust" rather than having it fall back to copying after all.
