From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_sdr-j-fm:_3.16-unstable-2023-12-07_=E2=86=92_3.?= =?utf-8?q?20-2025-10-07?=
Date: Sat, 04 Oct 2025 16:42:26 +0000
Message-ID: <448315.rc2404087196@nixpkgs.nixlore.dev>
In-Reply-To: <448315.rc2404077830@nixpkgs.nixlore.dev>
References: <448315@nixpkgs.nixlore.dev> <448315.rc2404077830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448315#discussion_r2404087196
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdr-j-fm/package.nix b/pkgs/by-name/sd/sdr-j-fm/package.nix
> @@ -3,41 +3,46 @@
> [...]
> -    rev = "8e3a67f8fbf72dd6968cbeb2e3d7d513fd107c71";
> -    hash = "sha256-l9WqfhDp2V01lhleYZqRpmyL1Ww+tJj10bjkMMlvyA0=";
> +    tag = finalAttrs.version;
> +    hash = "sha256-qNSmBVY1n5+DR9k1d+nY11gBrYS7Ah774R2FMgCR4ks=";
>    };
>  
> +  postPatch = ''
> +    substituteInPlace CMakeLists.txt --replace-warn "Qt5::Widgets" "Qt5::Widgets Qt5::Xml"

This change should be contributed upstream, and we should pull that patch instead of using `substituteInPlace`.
