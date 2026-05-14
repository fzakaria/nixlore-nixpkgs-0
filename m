From: "orderedstereographic" <orderedstereographic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/libvirtd: Dependency failure for libvirt legacy monolithic daemon.
Date: Thu, 14 May 2026 03:04:31 +0000
Message-ID: <501336.c4447089088@nixpkgs.nixlore.dev>
In-Reply-To: <501336@nixpkgs.nixlore.dev>
References: <501336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501336#issuecomment-4447089088
X-GitHub-Login: orderedstereographic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The solution I found was to persist `/var/lib/systemd/credential.secret` (in my case, I persist the entire `/var/lib/systemd` now)

---

I noticed that the reported instances of this failure were from people using impermanence (myself included). In my case, I persisted the entirety of `/var/lib/libvirt` including `secrets-encryption-key`.

I found this [post](https://bbs.archlinux.org/viewtopic.php?id=312671) where a commenter said:
> The root cause was a deleted /var/lib/systemd/credential.secret (systemd's master key). Running sudo systemd-creds setup regenerated it, but then libvirtd failed with "Decryption failed" because /var/lib/libvirt/secrets/secrets-encryption-key was still encrypted with the old key.

Libvirt [documentation](https://libvirt.org/secretencryption.html) states that it uses `systemd-creds encrypt`to encrypt its secret storage, and by default [systemd-creds encrypt](https://www.freedesktop.org/software/systemd/man/latest/systemd-creds.html#setup) creates credential.secret if it doesn't exist.

Deleting `/var/lib/libvirt/secrets/secrets-encryption-key` works because `virt-secret-init-encryption.service` only runs when that file doesn't exist, and it's what calls `systemd-creds encrypt` to create the libvirt secret storage.

The "Failed to determine local credential key: No such file or directory" error is a result of the `LoadCredentialEncrypted=secrets-encryption-key:/var/lib/libvirt/secrets/secrets-encryption-key` setting in `libvirtd.service` when the systemd secret doesn't exist.
