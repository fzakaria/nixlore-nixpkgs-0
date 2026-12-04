From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rambox: sync desktop file with the one shipped in the AppImage
Date: Fri, 04 Dec 2026 14:00:27 +0000
Message-ID: <597084.rc4800776665@nixpkgs.nixlore.dev>
In-Reply-To: <597084.patch.525fd528b6c9@nixpkgs.nixlore.dev>
References: <597084@nixpkgs.nixlore.dev> <597084.patch.525fd528b6c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597084#discussion_r4800776665
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rambox/package.nix b/pkgs/by-name/ra/rambox/package.nix
> @@ -17,9 +17,12 @@ appimageTools.wrapType2 rec {
> [...]
>      name = "rambox";
> -    exec = "rambox";
> +    comment = "Workspace manager";
> +    exec = "rambox %U";
>      icon = "rambox";
>      categories = [ "Network" ];
> +    mimeTypes = [ "x-scheme-handler/rambox" ];
> +    startupWMClass = "rambox";

I verified that the reason why MimeType was missing was not due to intentional omission but because the AppImage at the time it was added in 2022 did not have it set https://github.com/ramboxapp/download/releases/tag/v2.0.8

```
[Desktop Entry]
Name=Rambox
Exec=AppRun --no-sandbox %U
Terminal=false
Type=Application
Icon=rambox
StartupWMClass=Rambox
X-AppImage-Version=2.0.8
Categories=Network;
Comment=Workspace simplifier
```
