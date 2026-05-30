From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 8.2-unstable-2026-10-29
Date: Sat, 30 May 2026 21:31:43 +0000
Message-ID: <461881.rc3329349688@nixpkgs.nixlore.dev>
In-Reply-To: <461881.patch.197a42f8253f@nixpkgs.nixlore.dev>
References: <461881@nixpkgs.nixlore.dev> <461881.patch.197a42f8253f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461881#discussion_r3329349688
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polymc/package.nix b/pkgs/by-name/po/polymc/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +  lib,
> +  symlinkJoin,
> +  addDriverRunpath,
> +
> +  msaClientID ? null,
> +  msaRequired ? true,
> +  enableLTO ? false,
> +  gamemodeSupport ? stdenv.isLinux,

We probably also want a `mangohudSupport ? false` or `? stdenv.isLinux` input, to make mangohud optional. Most users probably won't need or want it.
