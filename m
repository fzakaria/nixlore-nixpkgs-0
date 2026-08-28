From: "ITGourmand" <ITGourmand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imageglass: init at 10.0.5.825
Date: Fri, 28 Aug 2026 10:15:49 +0000
Message-ID: <556549.rc3879800864@nixpkgs.nixlore.dev>
In-Reply-To: <556549.rc3876854901@nixpkgs.nixlore.dev>
References: <556549@nixpkgs.nixlore.dev> <556549.rc3876854901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556549#discussion_r3879800864
X-GitHub-Login: ITGourmand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imageglass/package.nix b/pkgs/by-name/im/imageglass/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +  pname = "imageglass";
> +  version = "10.0.5.825";
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  src = fetchurl {
> +    url = "https://github.com/d2phap/ImageGlass/releases/download/${finalAttrs.version}/ImageGlass_${finalAttrs.version}_linux-x64.tar.gz";

I actually tried building it from source first using buildDotnetModule. While it compiles without any errors, launching the application results in a continuous loop of runtime crash popups (failing to load assets/themes like Kobe-Light and throwing unhandled aggregate exceptions, as shown in the screenshot).

https://github.com/user-attachments/assets/143371f4-0870-471d-822a-bca65823cd5c

Since the pre-built archive works without issues, I used fetchurl as a temporary workaround to get a working package.

If you have any idea what might be missing or causing these runtime exceptions with the source build, I'd really appreciate your guidance! In the meantime, I'm going to dig deeper into the build today to try to find the root cause.
Here is the result of my last try
[package.nix.txt](https://github.com/user-attachments/files/31550208/package.nix.txt)
[deps.json](https://github.com/user-attachments/files/31550257/deps.json)
with this as a guide for the app's path
[script-pack-linux-x64-flatpak.sh](https://github.com/user-attachments/files/31550279/script-pack-linux-x64-flatpak.sh)
