From: "straight-shoota" <straight-shoota@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ameba: 1.6.4 -> 1.7.0
Date: Sat, 05 Sep 2026 19:15:40 +0000
Message-ID: <556782.rc3941766861@nixpkgs.nixlore.dev>
In-Reply-To: <556782.rc3887411134@nixpkgs.nixlore.dev>
References: <556782@nixpkgs.nixlore.dev> <556782.rc3887411134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556782#discussion_r3941766861
X-GitHub-Login: straight-shoota
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/ameba/package.nix b/pkgs/by-name/am/ameba/package.nix
> @@ -1,21 +1,21 @@
> [...]
>    fetchFromGitHub,
> -  crystal_1_17,
> +  crystal_1_19,
>    coreutils,
>  }:
>  let
> -  crystal = crystal_1_17;
> +  crystal = crystal_1_19;

Actually, for ameba it might be best to pin a specific compiler version.

Ameba interfaces with unstable compiler APIs. So updating the `crystal` package could easily break the ameba build (see https://github.com/crystal-ameba/ameba/pull/823 for example).

An ameba breakage during a crystal package update would create friction there. A version pin avoids that.

I'm not 100% sure about this, or if there are any guidelines on this for the nixpkgs ecosystem.
