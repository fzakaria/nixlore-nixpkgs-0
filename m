From: "luvvlyjude" <luvvlyjude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] linuxPackages.it87: install module through modules_install
Date: Wed, 04 Nov 2026 04:29:45 +0000
Message-ID: <576605.r5762945365@nixpkgs.nixlore.dev>
In-Reply-To: <576605@nixpkgs.nixlore.dev>
References: <576605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576605#pullrequestreview-5762945365
X-GitHub-Login: luvvlyjude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261104042945.Est2-SOhBy8OKiYKrU4bJQkOAPg9FGWTPSlrOfRADdc@z>

Approved.

Tested on fd4ec34 using `aggregateModules` (`boot.extraModulePackages` method) on `linuxPackages` (6.18.57) and `linuxPackages_latest` (7.3.0). Both build successfully and 7.3.0 includes `it87.ko.cer` installed next to the module.

The non-blocking suggestion inline is about the install directory `drivers/hwmon` resulting in the patched module not consistently loading over the in-tree one because of a `depmod` priority tie.

Related: #578004 also changes it87 but keeps the `kernel/drivers/hwmon` output path which causes a build failure because of conflicting subpaths with the in-tree `it87.ko.xz`.

> Commands and reasoning assisted by Claude Code (Opus 5.5). I ran the tests and wrote the entire review myself.

Reviewed-by: luvvlyjude <luvvlyjude@users.noreply.github.com>
