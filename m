From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dbus: read dbus files only from the system profile
Date: Fri, 27 Nov 2026 12:37:38 +0000
Message-ID: <573943.c7218480718@nixpkgs.nixlore.dev>
In-Reply-To: <573943@nixpkgs.nixlore.dev>
References: <573943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573943#issuecomment-7218480718
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok so I sat down this morning and reworked this a little bit so that we don't need to register so many packages explicitly, since I started to realise that otherwise `dbus.packages` will just become a second `environment.systemPackages`. I closed the open PRs that moved more packages into `systemPackages` and reverted the three that were already merged (luckily no conflicts yet).

This is ready for review now and should not cause any real change in behaviour, except for not printing all those warnings anymore upon every activation.
