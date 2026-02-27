From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.yt-dlp: exclude secretstorage dependency on Darwin
Date: Fri, 27 Feb 2026 08:59:30 +0000
Message-ID: <493943.rc2863274831@nixpkgs.nixlore.dev>
In-Reply-To: <493943.rc2859457918@nixpkgs.nixlore.dev>
References: <493943@nixpkgs.nixlore.dev> <493943.rc2859457918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493943#discussion_r2863274831
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yt/yt-dlp/package.nix b/pkgs/by-name/yt/yt-dlp/package.nix
> @@ -65,10 +67,13 @@ python3Packages.buildPythonApplication rec {
>        yt-dlp-ejs # keep pinned version in sync!
>      ];
>      curl-cffi = [ python3Packages.curl-cffi ];
> -    secretstorage = with python3Packages; [
> -      cffi
> -      secretstorage
> -    ];
> +    secretstorage = lib.optionals dbusSupport (

Is the updated version OK? I wasn't sure if explicitly listing the dependencies was preferred or not.
