From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limine: don't read all of /nix/store during installation
Date: Sun, 02 Aug 2026 12:32:40 +0000
Message-ID: <548388.rc3699015727@nixpkgs.nixlore.dev>
In-Reply-To: <548388.rc3698784869@nixpkgs.nixlore.dev>
References: <548388@nixpkgs.nixlore.dev> <548388.rc3698784869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548388#discussion_r3699015727
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
> @@ -1,4 +1,4 @@
> -#!@python3@/bin/python3 -B
> +#!@python3@/bin/python3 -BP

Sorry, may not have been very clear by accident. It was annoying to debug because it was hanging during imports and depended on the placement of import sys, and really took typing out to demonstrate just what was wrong. (I actually debugged it with py-spy which showed hangs during frozenlib.bootstrap).

In any case no worries, thanks for the merge. I will do a similar PR for rEFInd which appears to have the same problem.
