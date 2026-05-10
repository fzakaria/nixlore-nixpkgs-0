From: "nic11" <nic11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: remove Mesa dependencies
Date: Sun, 10 May 2026 21:49:21 +0000
Message-ID: <518611.rc3215578974@nixpkgs.nixlore.dev>
In-Reply-To: <518611.rc3215467352@nixpkgs.nixlore.dev>
References: <518611@nixpkgs.nixlore.dev> <518611.rc3215467352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518611#discussion_r3215578974
X-GitHub-Login: nic11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zoom-us/package.nix b/pkgs/by-name/zo/zoom-us/package.nix
> @@ -179,7 +178,6 @@ let
>        pkgs.libxi
>        pkgs.libxkbcommon
>        pkgs.libxslt
> -      pkgs.mesa
>        pkgs.mesa-demos

I had the same thought, but that probably only solving the potential issue of using the libraries. But then mesa-demos depends on mesa, so mesa is still in the closure? On the other hand, other libs like `libxkbcommon` or something probably add it to the closure nevertheless.

Anyway that's just my thoughts out loud, so sorry if I'm asking too much here. I'm still relatively new to Nix, so that's mostly just my curiosity here lol. I just randomly looked inside of this PR because it was the latest commit on master at the time.

The reason I paid attention here is because you mentioned that one of the main reasons for the PR was to minimise rebuild times
https://github.com/NixOS/nixpkgs/pull/518611#issuecomment-4415444912
