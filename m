From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] taskwarrior{2,3}: misc small changes
Date: Mon, 19 Oct 2026 17:20:31 +0000
Message-ID: <575978.rc4316731535@nixpkgs.nixlore.dev>
In-Reply-To: <575978.rc4314014834@nixpkgs.nixlore.dev>
References: <575978@nixpkgs.nixlore.dev> <575978.rc4314014834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575978#discussion_r4316731535
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taskwarrior3/package.nix b/pkgs/by-name/ta/taskwarrior3/package.nix
> @@ -20,6 +20,7 @@
>  
>    # nativeCheckInputs
>    python3,
> +  libfaketime,

The test is one that's skipped automatically if libfaketime isn't available rather than one that will fail and needs skipping explicitly.

That said, I spotted this while recompiling earlier today, but I'm not managing to reproduce the log now. I wonder if it's something to do with my earlier builds running on WSL, while I'm now running on bare-metal NixOS; that *shouldn't* make a difference, but I've definitely seen similar behaviour with Git tests around what `/bin/sh` points to.  I'll investigate further when I'm back at my work computer tomorrow...
