From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-boot: atomically update copied destination files
Date: Wed, 24 Sep 2025 12:33:01 +0000
Message-ID: <444960.rc2375636351@nixpkgs.nixlore.dev>
In-Reply-To: <444960.rc2374991842@nixpkgs.nixlore.dev>
References: <444960@nixpkgs.nixlore.dev> <444960.rc2374991842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444960#discussion_r2375636351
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

Honestly I kinda regret nitpicking this. I don't want to hold this PR up — the error behavior has been breaking real users' systems out there for long enough. Even though it's recoverable if you *know* what went wrong, it's quite unintuitive what went wrong and what would fix it.
