From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-rpi: fix eval on darwin
Date: Thu, 24 Jul 2025 11:22:03 +0000
Message-ID: <428023.c3113081254@nixpkgs.nixlore.dev>
In-Reply-To: <428023@nixpkgs.nixlore.dev>
References: <428023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428023#issuecomment-3113081254
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least there don't seem to be similar errors in the linux/kernel part:

```
% rg 'platforms =' pkgs/os-specific/linux/kernel
pkgs/os-specific/linux/kernel/manual-config.nix
526:          platforms = platforms.linux;

pkgs/os-specific/linux/kernel/linux-rpi.nix
46:            platforms = with lib.platforms; lib.intersectLists arm linux;
51:            platforms = with lib.platforms; lib.intersectLists (arm ++ aarch64) linux;

pkgs/os-specific/linux/kernel/perf/default.nix
213:    platforms = platforms.linux;

pkgs/os-specific/linux/kernel/htmldocs.nix
54:    platforms = lib.platforms.linux;

pkgs/os-specific/linux/kernel/gpio-utils.nix
27:    platforms = platforms.linux;
```
