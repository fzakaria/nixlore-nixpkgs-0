From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jalv: 1.6.8 -> 1.10.0
Date: Mon, 27 Jul 2026 04:17:36 +0000
Message-ID: <519669.rc3654368145@nixpkgs.nixlore.dev>
In-Reply-To: <519669.patch.e4231ae4de0c@nixpkgs.nixlore.dev>
References: <519669@nixpkgs.nixlore.dev> <519669.patch.e4231ae4de0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519669#discussion_r3654368145
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jalv/package.nix b/pkgs/by-name/ja/jalv/package.nix
> @@ -54,9 +54,10 @@ stdenv.mkDerivation (finalAttrs: {
>    mesonFlags = [
>      (lib.mesonEnable "portaudio" (!useJack))
>      (lib.mesonEnable "jack" useJack)
> -    (lib.mesonEnable "gtk2" false)
>      (lib.mesonEnable "gtk3" (!useQt))
>      (lib.mesonEnable "qt5" useQt)
> +    (lib.mesonEnable "qt6" false)

```suggestion
    (lib.mesonEnable "qt6" useQt)
```

And also it'll probably conflicts with qt5, then we should disable it, qt5 is eol
