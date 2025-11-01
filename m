From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] surge-XT: fix build; add build options, mrtnvgr to maintainers; no with lib; in meta
Date: Sat, 01 Nov 2025 16:38:44 +0000
Message-ID: <455919.rc2483790091@nixpkgs.nixlore.dev>
In-Reply-To: <455919.rc2483788932@nixpkgs.nixlore.dev>
References: <455919@nixpkgs.nixlore.dev> <455919.rc2483788932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455919#discussion_r2483790091
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surge-XT/package.nix b/pkgs/by-name/su/surge-XT/package.nix
> @@ -66,11 +76,23 @@ stdenv.mkDerivation rec {
> [...]
> +    substituteInPlace libs/libsamplerate/CMakeLists.txt --replace-fail \
> +      'cmake_minimum_required(VERSION 3.1..3.18)' \
> +      'cmake_minimum_required(VERSION 4.0)'
>    '';
>  
> +  passthru.updateScript = gitUpdater {
> +    inherit rev-prefix;
> +  };

The other simpler option would be to simply hard-code it again.
