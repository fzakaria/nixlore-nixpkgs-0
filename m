From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: build scripts_gdb
Date: Thu, 12 Feb 2026 11:51:13 +0000
Message-ID: <432405.c3890478106@nixpkgs.nixlore.dev>
In-Reply-To: <432405@nixpkgs.nixlore.dev>
References: <432405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432405#issuecomment-3890478106
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> EDIT3: there's GEN scripts/gdb/linux/constants.py in the logs... are we just copying from the wrong place?

Confirmed that copying `constants.py` from `$buildRoot` instead of `..` at the very end of `postInstall` solves the problem

> Or maybe copying 'at the wrong moment'? 👀

I think the `GEN ...` stuff happens either in `buildPhase` or during install, and `cp -L...` in `postInstall`
