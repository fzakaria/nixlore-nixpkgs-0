From: "PhiliPdB" <PhiliPdB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rapid-photo-downloader: 0.9.36 -> 0.9.37
Date: Tue, 14 Apr 2026 05:40:00 +0000
Message-ID: <502798.rc3077333995@nixpkgs.nixlore.dev>
In-Reply-To: <502798.rc3077179654@nixpkgs.nixlore.dev>
References: <502798@nixpkgs.nixlore.dev> <502798.rc3077179654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502798#discussion_r3077333995
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rapid-photo-downloader/package.nix b/pkgs/by-name/ra/rapid-photo-downloader/package.nix
> @@ -100,11 +84,23 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
> +  # about unwritable cache directories.
> +  versionCheckKeepEnvironment = [
> +    "QT_QPA_PLATFORM"
> +    "XDG_CACHE_HOME"
> +  ];
> +  preVersionCheck = ''
> +    export QT_QPA_PLATFORM=offscreen
> +    export XDG_CACHE_HOME=$(mktemp -d)

Didn't think about that, but doesn't resolve the issue for me. Adding it to the `checkNativeInputs` still results in these kinds of messages in the logs:
```
Fontconfig error: No writable cache directories
        /var/cache/fontconfig
        /.cache/fontconfig
```
Which is the same as not doing anything. So that is what I was cleaning up by setting `XDG_CACHE_HOME`.
