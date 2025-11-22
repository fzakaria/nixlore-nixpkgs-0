From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/etc-overlay: pad the mode when building the composefs dump
Date: Sat, 22 Nov 2025 15:56:16 +0000
Message-ID: <464031.rc2553210142@nixpkgs.nixlore.dev>
In-Reply-To: <464031.rc2553204038@nixpkgs.nixlore.dev>
References: <464031@nixpkgs.nixlore.dev> <464031.rc2553204038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464031#discussion_r2553210142
X-GitHub-Login: r-vdp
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

I didn't know about that syntax, yeah we can do that. I'll push that later since I'm afk right now.

I'd still throw an exception if the mode is not 3 or 4 chars though, to avoid surprising results.
