From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] patch-shebangs: optimize bash and add ANSI C implementation
Date: Mon, 02 Feb 2026 15:23:20 +0000
Message-ID: <482713.rc2754897356@nixpkgs.nixlore.dev>
In-Reply-To: <482713.patch.36971366b138@nixpkgs.nixlore.dev>
References: <482713@nixpkgs.nixlore.dev> <482713.patch.36971366b138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482713#discussion_r2754897356
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/patch-shebangs.sh b/pkgs/build-support/setup-hooks/patch-shebangs.sh
> @@ -23,6 +23,24 @@ fixupOutputHooks+=(patchShebangsAuto)
>  # $ patchShebangs --build configure
>  
>  patchShebangs() {
> +    # Use C implementation if available (much faster)

FYI, last time I tried to use C for setup hooks it was heavily discouraged, see https://github.com/NixOS/nixpkgs/pull/394610#issuecomment-2764646936.
