From: "ndenissov" <ndenissov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ONLYOFFICE DesktopEditors: updates
Date: Fri, 10 Jul 2026 06:03:31 +0000
Message-ID: <526315.rc3556712988@nixpkgs.nixlore.dev>
In-Reply-To: <526315.rc3556116366@nixpkgs.nixlore.dev>
References: <526315@nixpkgs.nixlore.dev> <526315.rc3556116366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526315#discussion_r3556712988
X-GitHub-Login: ndenissov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix b/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
> @@ -172,14 +193,13 @@ in
> [...]
>  buildFHSEnv {
>    inherit (derivation) pname version;
>  
>    targetPkgs = pkgs': [
>      curl
>      derivation
> -    noto-fonts-cjk-sans
> +    libGL

Definitely yes. I actually came to GitHub specifically to look for or create a PR regarding this exact issue.

Without `libGL` and with GPU Acceleration enabled, OnlyOffice log the following error on startup:

> ERR: Display.cpp:1021 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory

Currently, I'm forced to work around this by manually adding `libGL` to `nix-ld`. So I am interested in seeing this PR merged.
