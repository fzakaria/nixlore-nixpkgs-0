From: "LostAttractor" <LostAttractor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.sunshine: autoStart=true fires in GDM greeter session, causing double-start and silent crash on login
Date: Tue, 28 Apr 2026 23:31:54 +0000
Message-ID: <513458.c4339832595@nixpkgs.nixlore.dev>
In-Reply-To: <513458@nixpkgs.nixlore.dev>
References: <513458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513458#issuecomment-4339832595
X-GitHub-Login: LostAttractor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ConditionUser = "!@system"` does not solve the problem because systemd will think that the user of gdm is not the system user because its uid is not less than 1000.
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/display-managers/gdm.nix#L214
https://github.com/GNOME/gdm/blob/9acc721a55f74745194a02b325577a50fa39ce75/meson.build#L80
https://systemd.io/UIDS-GIDS/
