From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: ensure environment from display-manager.service is propagated
Date: Sat, 30 May 2026 17:06:12 +0000
Message-ID: <523948.c4583507874@nixpkgs.nixlore.dev>
In-Reply-To: <523948@nixpkgs.nixlore.dev>
References: <523948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523948#issuecomment-4583507874
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd also very much like to know why tf. GDM needs to leak its shit into my session at all

I don't think it needs to, or that it does this. Your session's `$PATH` shouldn't contain `${pkgs.gnome-session}/bin` with this PR. This makes sure the variables are present when `gdm` runs `gnome-shell` to show its login window; it shouldn't pass them down into your hyprland session. At least it doesn't for me in the GNOME session.
We are currently running gdm in an unsupported configuration (we should be using systemd-userdbd, but there are reasons we were unable to get it in for 26.05), so our workaround causes these issues AFAIK.
