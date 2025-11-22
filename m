From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/etc-overlay: pad the mode when building the composefs dump
Date: Sat, 22 Nov 2025 16:36:16 +0000
Message-ID: <464031.rc2553231501@nixpkgs.nixlore.dev>
In-Reply-To: <464031.rc2553204038@nixpkgs.nixlore.dev>
References: <464031@nixpkgs.nixlore.dev> <464031.rc2553204038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464031#discussion_r2553231501
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/build-composefs-dump.py b/nixos/modules/system/etc/build-composefs-dump.py
> @@ -61,7 +61,17 @@ def __init__(
> [...]
> +
> +        # We need to pad the mode, because we will later use the concatentation
> +        # filetype|mode, which assumes that the mode has a length of 4.
> +        match len(mode):
> +            case 3:
> +                self.mode = "0" + mode
> +            case 4:
> +                self.mode = mode

>  A numeric mode is from one to four octal digits (0-7), derived by adding up the bits with values 4, 2, and 1. Omitted digits are assumed to be leading zeros.

from chmod(1)

I think just padding is fine as it's what the chmod command does (and thus what setup-etc.pl does as well).
