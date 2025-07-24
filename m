From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phira{,-unwrapped,-free}: init at 0.6.7
Date: Thu, 24 Jul 2025 17:42:35 +0000
Message-ID: <426525.c3114310734@nixpkgs.nixlore.dev>
In-Reply-To: <426525@nixpkgs.nixlore.dev>
References: <426525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426525#issuecomment-3114310734
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What are `phira-main`, `phira-monitor` and `prpr-pbc` in `$out/bin`? Are they supposed to work? Currently they just exit with segfault.

`phira-monitor` needs to be wrapped with `libGL` and `PHIRA_ROOT`, and you also need to put a `monitor-config.yml` in `PHIRA_ROOT` with the fields `email`, `password`, `server`, `roomId`. Otherwise, it will just exist with segfault. It is used to see the current status of a multiplayer stage.

`prpr-pbc` is a command line tool to convert between different chart formats. It exits with segfaul if you do not provide any command line options.

`phira-main` is just unwrapped `phira`.

> It is copying the whole `assets` to `~/.local/share/phira` on launch. Can we prevent that? Downloaded files should be in `~/.local/share/phira/data` I guess.

I would like to put assets and downloaded files in different locations, but then I need to do some large refactoring of the code base.
