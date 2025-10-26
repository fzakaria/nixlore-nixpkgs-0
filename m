From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rare: 1.10.11 -> 1.11.3
Date: Sun, 26 Oct 2025 13:15:26 +0000
Message-ID: <452754.rc2463808631@nixpkgs.nixlore.dev>
In-Reply-To: <452754.rc2462742636@nixpkgs.nixlore.dev>
References: <452754@nixpkgs.nixlore.dev> <452754.rc2462742636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452754#discussion_r2463808631
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rare/package.nix b/pkgs/by-name/ra/rare/package.nix
> @@ -1,46 +1,52 @@
> [...]
>      qtawesome
>      requests
> -    typing-extensions
>    ];
>  
>    dontWrapQtApps = true;
>  
> +  # runtime deps check fails on the pyside6-essentials virtual package

Thank you for the suggestion! I made some changes, please let me know if it is acceptable.
Now instead of always failing to find `PySide6-Essentials` it proceeds correctly, and if I comment out the pyside6 dependency, it fails build like this:
```
> Checking runtime dependencies for rare-1.11.3-py3-none-any.whl
       >   - pyside6 not installed
```
