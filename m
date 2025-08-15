From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Dedup bcachefs filesystems before unlocking
Date: Fri, 15 Aug 2025 00:05:36 +0000
Message-ID: <429126.c3190243408@nixpkgs.nixlore.dev>
In-Reply-To: <429126@nixpkgs.nixlore.dev>
References: <429126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429126#issuecomment-3190243408
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I kind of think this isn't the right level to do this at. I'm going to ignore scripted stage 1 for the moment, because the options we have for systemd stage 1 and for stage 2 are much broader and more interesting.

For one thing, the thing we actually want to dedup on is the FS UUID, not the devices and not the mountpoints. Technically, robustly speaking, this information is only available at runtime.

Separately, `systemd-cryptsetup` avoids password reentry among multiple LUKS devices by simply sharing a kernel keyring key among them, with a common name: `cryptsetup`.

Finally, there are PAM modules that read the `cryptsetup` keyring key to auto-unlock things like GNOME keyring.

So I think what I'm getting at is... For systemd stage 1 and stage 2, we should simply change the `systemd-ask-password` call to use `--keyname=cryptsetup` and `--accept-cached`. That way we can share an encryption passphrase among multiple file systems, LUKS, and userspace keyrings. That way it isn't necessary to attempt to deduplicate the services at eval time when we don't have enough information. This will require adding `KeyringMode=shared` to the services.

As for scripted stage 1... Well to be frank we're hoping to put that on life support in general here soon so I'd rather just advise people to switch to systemd stage 1.
