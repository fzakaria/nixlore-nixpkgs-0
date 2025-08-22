From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nsncd: /var/run/nscd/socket cannot be created
Date: Fri, 22 Aug 2025 18:31:09 +0000
Message-ID: <432251.c3215256936@nixpkgs.nixlore.dev>
In-Reply-To: <432251@nixpkgs.nixlore.dev>
References: <432251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432251#issuecomment-3215256936
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found it (easier than expected): https://gitlab.gnome.org/GNOME/gdm/-/blob/e75f606cf325dba1787e990ff8ea7bce48d5dfd4/daemon/main.c#L181

cc @NixOS/gnome this is dangerous and most definitely *bad* if it runs before systemd-tmpfiles

Turns out GDM will create `/var/run` as directory if it does not exist yet, preventing `systemd-tmpfiles` from creating it. The trivial fix would be to make our gdm service wait for `systemd-tmpfiles` before starting.
