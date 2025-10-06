From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/resolvconf: Start script empty
Date: Mon, 06 Oct 2025 22:22:09 +0000
Message-ID: <449232.c3374466272@nixpkgs.nixlore.dev>
In-Reply-To: <449232@nixpkgs.nixlore.dev>
References: <449232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449232#issuecomment-3374466272
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/nix/store/ld071g5kj8qj08b81icg1mb27vfkpx77-unit-script-resolvconf-start/bin/resolvconf-start` should contain the following:

```sh
#!/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/bash
set -e

/nix/store/jvl7v9sc4hzl2wjf9jf7ax4zmx5z7rad-openresolv-3.16.5/bin/resolvconf -u
chgrp resolvconf /etc/resolv.conf
chmod g=u /etc/resolv.conf
/nix/store/03xyz7ls27b2nlnp8bpn7l5c0nbvzj3k-acl-2.3.2-bin/bin/setfacl -R \
  -m group:resolvconf:rwx \
  -m default:group:resolvconf:rwx \
  /run/resolvconf


```

Can you confirm that the file is empty on your system? If so, you might have a corrupted Nix store. In any case, I don't see a resolvconf-related issue here.
