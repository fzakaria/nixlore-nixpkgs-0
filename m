From: "kugland" <kugland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] nixos/transmission: Apparmor: Allow locking config dir
Date: Sun, 15 Nov 2026 21:16:28 +0000
Message-ID: <588107.c6901492022@nixpkgs.nixlore.dev>
In-Reply-To: <588107@nixpkgs.nixlore.dev>
References: <588107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588107#issuecomment-6901492022
X-GitHub-Login: kugland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this on nixos-26.05 with `transmission_4` 4.1.4: the daemon exited with `Another process is already using '/var/lib/transmission/.config/transmission-daemon` while the kernel log showed AppArmor denying `file_lock` (`k`) on `.config/transmission-daemon/lock`. Adding an equivalent rule to the profile fixed it, and the service starts normally again. LGTM, thanks!
