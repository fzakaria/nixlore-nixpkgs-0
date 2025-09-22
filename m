From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-boot: atomically update copied destination files
Date: Mon, 22 Sep 2025 12:06:32 +0000
Message-ID: <444960.rc2367991842@nixpkgs.nixlore.dev>
In-Reply-To: <444960.rc2366257078@nixpkgs.nixlore.dev>
References: <444960@nixpkgs.nixlore.dev> <444960.rc2366257078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444960#discussion_r2367991842
X-GitHub-Login: sternenseemann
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

Done and tested again. (For some reason I was thinking the cleanup happens after, but with the way things are this is indeed easy.)

Looks like filesystem and storage device state diverging could be a further concern. `shutil.copyfile()` would probably use `sendfile(2)`, but doesn't call `fsync(2)` afterwards.
