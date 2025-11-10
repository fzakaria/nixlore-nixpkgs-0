From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bash: replace `util-linux` with `util-linuxMinimal`
Date: Mon, 10 Nov 2025 15:06:18 +0000
Message-ID: <441781.rc2510925120@nixpkgs.nixlore.dev>
In-Reply-To: <441781.rc2508355776@nixpkgs.nixlore.dev>
References: <441781@nixpkgs.nixlore.dev> <441781.rc2508355776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441781#discussion_r2510925120
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
> @@ -49,7 +49,7 @@ lib.warnIf (withDocs != null)
>      # bionic libc is super weird and has issues with fortify outside of its own libc, check this comment:
>      # https://github.com/NixOS/nixpkgs/pull/192630#discussion_r978985593
>      # or you can check libc/include/sys/cdefs.h in bionic source code
> -    ++ lib.optional (stdenv.hostPlatform.libc == "bionic") "fortify";
> +    ++ lib.optionals (stdenv.hostPlatform.libc == "bionic") [ "fortify" ];

Sure, given those reasons and that I don't feel strongly about optional vs optionals I agree with the change
