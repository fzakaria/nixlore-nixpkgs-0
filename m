From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limine: don't read all of /nix/store during installation
Date: Sun, 02 Aug 2026 12:17:48 +0000
Message-ID: <548388.rc3698976631@nixpkgs.nixlore.dev>
In-Reply-To: <548388.rc3698784869@nixpkgs.nixlore.dev>
References: <548388@nixpkgs.nixlore.dev> <548388.rc3698784869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548388#discussion_r3698976631
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
> @@ -1,4 +1,4 @@
> -#!@python3@/bin/python3 -B
> +#!@python3@/bin/python3 -BP

I think I finally understand what you're only saying between the lines:

 `sys.path` containing an empty string (which is the case if `-P` is not passed in the shebang) causes the python interpreter to read from the script directory (not cwd). And if the script is placed directly at the root of a store path (the case for the limine script), it'll traverse the entire /nix/store.

Please update the commit message to contain this info, instead of asking reviewers to deduce it. This took me way more time than necessary.
