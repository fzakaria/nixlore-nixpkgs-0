From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/weblate: local ssh wrapper points to store path of ssh binary
Date: Tue, 26 Aug 2025 10:15:38 +0000
Message-ID: <437065.c3223541308@nixpkgs.nixlore.dev>
In-Reply-To: <437065@nixpkgs.nixlore.dev>
References: <437065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437065#issuecomment-3223541308
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good find, never noticed these wrappers before.

Interestingly, for me the content of /var/lib/weblate/ssh/bin-df2b168dfff1f26f/ssh is

```sh
#!/bin/sh
exec None \
    -o "UserKnownHostsFile=/var/lib/weblate/ssh/known_hosts" \
    -o "IdentityFile=/var/lib/weblate/ssh/id_rsa" \
    -o "IdentityFile=/var/lib/weblate/ssh/id_ed25519" \
    -o StrictHostKeyChecking=yes \
    -o HashKnownHosts=no \
    -o UpdateHostKeys=yes \
    -F /var/lib/weblate/ssh/config \
     \
    "$@"
```

Ideally upstream would get rid of wrappers, but I think for now the best course of action is to fix [the logic which figures out the location of the ssh executable](https://github.com/WeblateOrg/weblate/blob/main/weblate/vcs/ssh.py#L368-L375) and just set it to `ssh` (or `scp`). Maybe just checking for the case when the path starts with `/nix/store` would be enough and upstream might be convinced that this doesn't break anything else.
