From: "luvvlyjude" <luvvlyjude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/58] linuxPackages: add kernelModuleInstallHook, apply hook to appropriate packages
Date: Wed, 04 Nov 2026 04:53:30 +0000
Message-ID: <578004.r5763281040@nixpkgs.nixlore.dev>
In-Reply-To: <578004@nixpkgs.nixlore.dev>
References: <578004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578004#pullrequestreview-5763281040
X-GitHub-Login: luvvlyjude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Tested some packages on 622ec2f using `aggregateModules` (`boot.extraModulePackages` method) on `linuxPackages_latest` (7.3.0). At least three packages in this PR set `kernelModuleInstallDir` to the same path as the corresponding in-tree module resulting in each conflicting with the kernel's module and failing the build:

- `it87`: `kernel/drivers/hwmon/it87.ko.xz`
- `asus-ec-sensors`: `kernel/drivers/hwmon/asus-ec-sensors.ko.xz`
- `liquidtux`: `kernel/drivers/hwmon/nzxt-kraken2.ko.xz`

These should keep the default `updates`. I left a suggestion on it87 inline because that is the specific module that has me chasing down this issue, but the other two modules doing this should have the same change.

> Commands and reasoning assisted by Claude Code (Opus 5.5). I ran the tests and wrote this entire review myself.
