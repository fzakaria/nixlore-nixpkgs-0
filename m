From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] audit: 4.1.1-unstable-2025-08-01 -> 4.1.2, cleanup
Date: Sun, 14 Sep 2025 19:05:01 +0000
Message-ID: <441506.c3289794650@nixpkgs.nixlore.dev>
In-Reply-To: <441506@nixpkgs.nixlore.dev>
References: <441506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441506#issuecomment-3289794650
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not convinced that it is a particularly good idea to rely more on upstream:

1. I find the upstream service weird/inferior: why is it set to Type=forking? Type=simple is much better and what the systemd docs suggest to use whenever possible: https://www.freedesktop.org/software/systemd/man/latest/systemd.service.html#PIDFile=
2. What we currently do to load the rules is superior to augenrules: (a) it's not a script (b) augenrules does something we do not need on NixOS and putting things into /etc is a hack that makes our boot process needlessly bloated. By introducing augenrules we have an unnecessary dependency on bash for using the audit subsystem which I would like to avoid. I suggest we actually drop augenrules instead of trying to fix it.
