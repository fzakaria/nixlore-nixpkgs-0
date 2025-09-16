From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: use Markers systemd unit property
Date: Tue, 16 Sep 2025 13:02:27 +0000
Message-ID: <439222.c3298672305@nixpkgs.nixlore.dev>
In-Reply-To: <439222@nixpkgs.nixlore.dev>
References: <439222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439222#issuecomment-3298672305
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is more things that run ExecStop, e.g. audit and apparmor to clean up rules/profiles respectively. It is not super uncommon, and we can't really make our default depend on whether we define ExecStop in nix, because services we load from packages may ship an ExecStop that nix is unaware of at eval time.

Changing the default would obviously be a breaking change. I'm not trying to avoid that.

I just think the default is the wrong default. As *most* systemd services would benefit from `try-reload-or-restart --marked` as opposed to `systemctl stop && systemctl start`.

We'd have to make sure nothing breaks and document the new default obviously but I feel like it's a default worth changing.
