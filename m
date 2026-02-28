From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.yt-dlp: exclude secretstorage dependency on Darwin
Date: Sat, 28 Feb 2026 18:24:14 +0000
Message-ID: <493943.rc2867738776@nixpkgs.nixlore.dev>
In-Reply-To: <493943.rc2859457918@nixpkgs.nixlore.dev>
References: <493943@nixpkgs.nixlore.dev> <493943.rc2859457918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493943#discussion_r2867738776
X-GitHub-Login: SuperSandro2000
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

> I don't see why the current PR code is a problem, with `!dbusSupport` it will simply return an empty list. Concating an empty list is a no-op.

That is not matching what upstream is doing https://github.com/yt-dlp/yt-dlp/blob/6f796a2bff332f72c3f250207cdf10db852f6016/pyproject.toml#L66-L70
