From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phonon: disable unstable experimental API
Date: Mon, 17 Aug 2026 00:26:54 +0000
Message-ID: <508812.rc3793198222@nixpkgs.nixlore.dev>
In-Reply-To: <508812.patch.ee62012a92e5@nixpkgs.nixlore.dev>
References: <508812@nixpkgs.nixlore.dev> <508812.patch.ee62012a92e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508812#discussion_r3793198222
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/misc/phonon/default.nix b/pkgs/kde/misc/phonon/default.nix
> @@ -33,6 +33,8 @@ mkKdeDerivation rec {
>    cmakeFlags = [
>      "-DPHONON_BUILD_QT5=0"
>      "-DPHONON_BUILD_QT6=1"
> +    # Newer Clang rejects the experimental library's out-of-range enum casts.

That is the wrong reason for the right thing. I think we probably want to disable experimental features because they are experimental and not stable, but not because clang finds some warnings in there which are being treated as errors.
