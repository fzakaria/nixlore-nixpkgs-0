From: "aurelivia" <aurelivia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/uwsm: Could not find entry
Date: Wed, 04 Feb 2026 20:20:37 +0000
Message-ID: <485123.c3849555731@nixpkgs.nixlore.dev>
In-Reply-To: <485123@nixpkgs.nixlore.dev>
References: <485123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485123#issuecomment-3849555731
X-GitHub-Login: aurelivia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not actually seeing `${sessionData.desktops}/share` in `$XDG_DATA_DIRS` anymore, and I don't see `environment.sessionVariables.XDG_DATA_DIRS` even defined in my eval'd config. My previous generation has the path and thus I would assume that is the crux of the issue here.

EDIT: Okay, so I noticed that all of that relevant config is behind `services.displayManager.enable`, and sure enough in my latest generation that is `false` for some reason. I rolled back to my last lockfile which was [this commit](https://github.com/NixOS/nixpkgs/tree/80e4adbcf8992d3fd27ad4964fbb84907f9478b0), and inspected it against my identical config, and the value is `true`. So at some point since then and now, something has overridden it, and thus the desktop entries are not being added to XDG_DATA_DIRS
