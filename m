From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-boot: atomically update copied destination files
Date: Tue, 23 Sep 2025 23:02:54 +0000
Message-ID: <444960.rc2373639620@nixpkgs.nixlore.dev>
In-Reply-To: <444960.rc2373228149@nixpkgs.nixlore.dev>
References: <444960@nixpkgs.nixlore.dev> <444960.rc2373228149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444960#discussion_r2373639620
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -64,7 +64,15 @@ class SystemIdentifier(NamedTuple):
> [...]
>      if not dest.exists():
> -        shutil.copyfile(source, dest)
> +        tmpfile = dest.with_suffix(dest.suffix + '.tmp')
> +
> +        # Since we clean up any files we don't expect to be there prior to running,
> +        # tmpfile shouldn't exist, but let's make this assumption explicit
> +        if tmpfile.exists():
> +            raise Exception(f"Temporary file {tmpfile} already exists. It should have been cleaned up by remove_old_entries(), are multiple instances of systemd-boot-builder running in parallel?")

Done, I did not realize the standard library exposed this quite so conveniently. Note that we have to use `mkstemp` since we want a path, not an open file object (which would be deleted on garbage collection).
