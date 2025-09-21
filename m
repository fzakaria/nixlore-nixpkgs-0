From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-boot: atomically update copied destination files
Date: Sun, 21 Sep 2025 14:34:51 +0000
Message-ID: <444960.rc2366257078@nixpkgs.nixlore.dev>
In-Reply-To: <444960.patch.85c7452e8043@nixpkgs.nixlore.dev>
References: <444960@nixpkgs.nixlore.dev> <444960.patch.85c7452e8043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444960#discussion_r2366257078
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

> This fix is the simplest possible, deleting the file if an exception occurs before re-raising it. A better solution would be (as noted in the comment) to use a temporary file in /boot and only moving the file to its destination after it has been successfully copied. This would be even more robust, but requires a little redesign of systemd-boot-builder, so it is left as future work.

I don't understand why we can't just do this here. File names here are of the form `{store_hash}-{name}.efi`, so if we just write to `{store_hash}-{name}.efi.tmp` (no random affix needed, but shouldn't hurt) and rename(2) it to the correct destination, it should work without taking excessive space, since it would be deleted in `remove_old_entries()` since it isn't in the known file list
