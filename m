From: "ony" <ony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services/networking/wpa_supplicant.nix: failed chown due to Read-only file system
Date: Sun, 31 May 2026 20:34:38 +0000
Message-ID: <526488.c4588003067@nixpkgs.nixlore.dev>
In-Reply-To: <526488@nixpkgs.nixlore.dev>
References: <526488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526488#issuecomment-4588003067
X-GitHub-Login: ony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like problem is

https://github.com/NixOS/nixpkgs/blob/b51242d7d43689db2f3be91bd05d5b24fbb469c4/nixos/modules/services/networking/wpa_supplicant.nix#L157-L161

when `extraConfigFiles` point inside of `/etc/wpa_supplicant` this breaks that `chown -R`

https://github.com/NixOS/nixpkgs/blob/b51242d7d43689db2f3be91bd05d5b24fbb469c4/nixos/modules/services/networking/wpa_supplicant.nix#L122-L126

Note that `/etc/wpa_supplicant` already bound read-write

https://github.com/NixOS/nixpkgs/blob/b51242d7d43689db2f3be91bd05d5b24fbb469c4/nixos/modules/services/networking/wpa_supplicant.nix#L148-L149

So not having read-only bind would avoid issue and will work for users trying same migration path I choose.

I'm not sure what was intent of `chmod` on folder recursively. If it was only to change permissions on folder as in case with `/run/wpa_supplicant/client` then dropping `-R` would work too.

https://github.com/NixOS/nixpkgs/blob/b51242d7d43689db2f3be91bd05d5b24fbb469c4/nixos/modules/services/networking/wpa_supplicant.nix#L128-L132
