From: "pborzenkov" <pborzenkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/calibre-web: fix book cover not showing up due to cache directory defaults to cps path under /nix/store/
Date: Mon, 11 Aug 2025 21:30:24 +0000
Message-ID: <432604.c3176958920@nixpkgs.nixlore.dev>
In-Reply-To: <432604@nixpkgs.nixlore.dev>
References: <432604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432604#issuecomment-3176958920
X-GitHub-Login: pborzenkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stepbrobd 

I think it needs to be a relative path. From `systemd.exec` manpage:

> RuntimeDirectory=, StateDirectory=, CacheDirectory=, LogsDirectory=, ConfigurationDirectory=[¶](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#RuntimeDirectory=)
These options take a whitespace-separated list of directory names. The specified directory names must be relative, and may not include "..".
