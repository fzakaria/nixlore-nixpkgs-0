From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/libvirtd: swtpm fails to create statedir (/var/lib/swtpm-localca)
Date: Wed, 01 Jul 2026 22:11:18 +0000
Message-ID: <537295.c4860439020@nixpkgs.nixlore.dev>
In-Reply-To: <537295@nixpkgs.nixlore.dev>
References: <537295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537295#issuecomment-4860439020
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I'm actually kinda curious why its saying permission denied to creating the state directory. Any clue?~~ Oh woops, its the user lacking perms lol.

I suppose for creating the directory we could do a few things, no idea what's "cleaner":
a. create the directory using `systemd-tmpfiles`
b. configure the state directory in the systemd unit itself when `qemu.swtpm.enable` is true

I'm personally leaning towards the `systemd-tmpfiles` method but I suppose either works here tbh.
