From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lms: add settings module
Date: Sat, 06 Sep 2025 07:27:37 +0000
Message-ID: <440607.c3261497314@nixpkgs.nixlore.dev>
In-Reply-To: <440607@nixpkgs.nixlore.dev>
References: <440607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440607#issuecomment-3261497314
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works, but I think it's fragile.
It reads the lms.conf that's included in the package and replaces the option lines with the values you selected with `sed`.

The lms.conf format is not toml. It has semi-colons at each line end. But running it with a toml file works as well.

I guess we can use the toml config generator to create a config file from scratch.
Which should be trivial to do for most options except the one's that are resource paths. like `ffmpeg-file`, `wt-resources`, `docroot`,...
