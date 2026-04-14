From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] optiland: init at 0.6.0
Date: Tue, 14 Apr 2026 10:10:26 +0000
Message-ID: <509199.c4243074868@nixpkgs.nixlore.dev>
In-Reply-To: <509199@nixpkgs.nixlore.dev>
References: <509199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509199#issuecomment-4243074868
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In this case I would probably drop the full customization completely and use your second alternative and explicitly override `dependencies` to add `python3.pkgs.optiland.passthru.optional-dependencies.{gui, torch}` inside the top-level application.

The 2nd alternative is building an environment that will use the existing `python3.pkgs.optiland` package and wrap the executables of it with Qt and other python dependencies - not _overriding_ `python3.pkgs.optiland` with the additional dependencies.

I wrote something using `buildEnv`, your review will be appreciated. If this is good in your opinion I will squash the last commit to the `optiland: init` commit.
