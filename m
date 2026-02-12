From: "Awakened-Redstone" <Awakened-Redstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains.jdk: 21.0.9-1163.86 -> 25.0.2-b329.72
Date: Thu, 12 Feb 2026 20:22:40 +0000
Message-ID: <485812.c3893199617@nixpkgs.nixlore.dev>
In-Reply-To: <485812@nixpkgs.nixlore.dev>
References: <485812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485812#issuecomment-3893199617
X-GitHub-Login: Awakened-Redstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was a small issue I encountered with the OpenJDK package when working on this port, which was with [this line](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/openjdk/generic.nix#L339), where it sets `--with-vendor-version-string` to `(nix)`, which isn't quoted, and resulted in bash trying to parse the parenthesis and failing, it is handled by the override, so isn't currently an issue.

I've considered opening an issue on that, as my previous attempts of fixing it on the OpenJDK package failed (I'm unsure on if I forgot to commit locally before testing or not), but it seems to only affect JBR 25
