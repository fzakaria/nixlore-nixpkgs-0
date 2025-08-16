From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitFull: fix cross compilation evaluate and build
Date: Sat, 16 Aug 2025 17:39:14 +0000
Message-ID: <432788.rc2280519647@nixpkgs.nixlore.dev>
In-Reply-To: <432788.rc2280437712@nixpkgs.nixlore.dev>
References: <432788@nixpkgs.nixlore.dev> <432788.rc2280437712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432788#discussion_r2280519647
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1202,9 +1202,9 @@ with pkgs;
>  
>    # The full-featured Git.
>    gitFull = git.override {
> -    svnSupport = true;
> +    svnSupport = stdenv.buildPlatform == stdenv.hostPlatform;
>      guiSupport = true;
> -    sendEmailSupport = true;
> +    sendEmailSupport = stdenv.buildPlatform == stdenv.hostPlatform;

Ah, right, I guess that condition shouldn't be used blindly. My bad.
