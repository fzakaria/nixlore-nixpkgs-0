From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.btf: init
Date: Mon, 26 Jan 2026 16:21:30 +0000
Message-ID: <484057.c3800462902@nixpkgs.nixlore.dev>
In-Reply-To: <484057@nixpkgs.nixlore.dev>
References: <484057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484057#issuecomment-3800462902
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Add a new `linuxPackages.btf` package that includes the given kernel's btf-generated `vmlinux.h`. Some packages, such as systemd, require a kernel's data structures and functions generated from btf for full functionality.

The systemd case has been extensively discussed (both in https://github.com/NixOS/nixpkgs/pull/404864 and on Matrix) and it sounds like a solution is possible that does not require packaging vmlinux.h files for particular kernel versions that may not be portable to other kernel versions at runtime.  Hopefully the upstream systemd contribution mentioned in the linked thread materialises soon.
