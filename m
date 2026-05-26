From: "thkukuk" <thkukuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] account-utils: init at 1.3.0, nixos/account-utils: init
Date: Tue, 26 May 2026 08:20:31 +0000
Message-ID: <453557.c4542051011@nixpkgs.nixlore.dev>
In-Reply-To: <453557@nixpkgs.nixlore.dev>
References: <453557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453557#issuecomment-4542051011
X-GitHub-Login: thkukuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> For anyone curious about why `pam_unix_ng` exists, [this blog post](https://www.thkukuk.de/blog/no_new_privs/) by the `account-utils` author (sort of) explains. It's still not clear to me why it has to be a whole new implementation instead of a patch, though.

@Majiir  If you look at the old pam_unix code and try to implement it you know it. The old code contains meanwhile so many workarounds and hacks, that it isn't really maintainable anymore. I tried that first (and pam_unix.so has a hook), but in the end  a complete, clean rewrite of pam_unix (like with several other Linux-PAM modules) is overdue.
