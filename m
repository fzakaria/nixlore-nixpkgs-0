From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sudo: escape special characters in sudoers commands
Date: Tue, 03 Nov 2026 17:06:43 +0000
Message-ID: <582735.c6610436815@nixpkgs.nixlore.dev>
In-Reply-To: <582735@nixpkgs.nixlore.dev>
References: <582735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582735#issuecomment-6610436815
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think `:` should be automatically escaped here. There are valid use cases for unescaped colons in sudoers files, for example specifying a digest (`sha256:abcdef...`) or using regexes (`[[:digit:]]`). See [the sudoers documentation](https://www.sudo.ws/docs/man/1.9.17/sudoers.man/). I think the only safe approach here would be to manually escape things when needed. The same goes for the other characters being escaped here.
