From: "Nivalux" <Nivalux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: 2.1.0 -> 2.1.1
Date: Sun, 05 Jul 2026 13:46:32 +0000
Message-ID: <538375.c4886263075@nixpkgs.nixlore.dev>
In-Reply-To: <538375@nixpkgs.nixlore.dev>
References: <538375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538375#issuecomment-4886263075
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doing some [digging](https://github.com/NixOS/nixpkgs/pull/233386), the `no-settings.nix` test was added just from another unrelated issue. This was 3 years ago, I'm tempted to just remove the test and see how it goes from there. I see the relevant people to these tests are @chkno and @doronbehar

Why does that test fail though? I also took a look and it checks, if you are using default settings via
`cleanedConfig = lib.converge (lib.filterAttrsRecursive (_: v: v != null && v != { })) cfg.settings;`
which should result in no `syncthing-init.service` being created. And the test did work on master. Did it fail for you when testing it on the nixpkgs-unstable branch?

Maybe this is related: https://github.com/NixOS/nixpkgs/pull/529449
Did your branch already include this PR?
