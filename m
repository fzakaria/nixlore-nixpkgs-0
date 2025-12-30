From: "half-duplex" <half-duplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/rtorrent: dump core
Date: Tue, 30 Dec 2025 00:26:05 +0000
Message-ID: <445186.c3697904978@nixpkgs.nixlore.dev>
In-Reply-To: <445186@nixpkgs.nixlore.dev>
References: <445186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445186#issuecomment-3697904978
X-GitHub-Login: half-duplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`@chown` [does include](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#:~:text=%40chown) `fchownat2()` "and related calls"

`~` inverts, and rules apply in order:
> if you have started with an allow list rule for read() and write(), and right after it add a deny list rule for write(), then write() will be removed from the set.)

It's annoyingly non-obvious to confirm `~@privileged` includes `fchownat2()`, but it must if the current order breaks it.
