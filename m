From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-boot: atomically update copied destination files
Date: Sun, 21 Sep 2025 20:35:29 +0000
Message-ID: <444960.rc2366383332@nixpkgs.nixlore.dev>
In-Reply-To: <444960.rc2366257078@nixpkgs.nixlore.dev>
References: <444960@nixpkgs.nixlore.dev> <444960.rc2366257078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444960#discussion_r2366383332
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -64,7 +64,18 @@ class SystemIdentifier(NamedTuple):
> [...]
> +        except:
> +            # We should never leave a partially written file in /boot
> +            # since we would not re-write it on subsequent runs.
> +            # FIXME: This approach is not resistant to e.g. SIGKILL,
> +            # it would be better to write to a temporary file first
> +            # and move it into place later.
> +            dest.unlink()
> +            raise

Huh, this really was the only use of `shutil.copyfile`. I guess we'd need a `fsync`-ing version of `shutil.copyfile` to make sure the file was written before the rename then.
