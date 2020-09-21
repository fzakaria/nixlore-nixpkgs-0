From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate boot.cleanTmpDir?
Date: Mon, 21 Sep 2020 11:06:57 +0000
Message-ID: <96753.c696046808@nixpkgs.nixlore.dev>
In-Reply-To: <96753@nixpkgs.nixlore.dev>
References: <96753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96753#issuecomment-696046808
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does systemd enable this clearing by default?

Yes, systemd ships with `tmpfiles.d/tmp.conf` since 2011 (https://github.com/systemd/systemd/commit/f08fce88206f7315cff24678590cd73cd5e75f95) but IIRC most distributions don't install it. For NixOS we ship if since 3ef51159639a2f9d660de0bb94d71b4afce85def (part of 20.03 but AFAIK we never mentioned the new behaviour in the release notes).

Disabling /tmp cleaning (`tmpfiles.d/tmp.conf`) currently requires a manual override (see #96766).
