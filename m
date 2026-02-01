From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] various: move to pkgs/by-name
Date: Sun, 01 Feb 2026 12:36:10 +0000
Message-ID: <483842.rc2751162597@nixpkgs.nixlore.dev>
In-Reply-To: <483842.rc2727758266@nixpkgs.nixlore.dev>
References: <483842@nixpkgs.nixlore.dev> <483842.rc2727758266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483842#discussion_r2751162597
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/virtualgl/package.nix b/pkgs/by-name/vi/virtualgl/package.nix
> @@ -2,7 +2,9 @@
>    stdenv,
>    lib,
>    virtualglLib,
> -  virtualglLib_i686 ? null,
> +  pkgsi686Linux,
> +  virtualglLib_i686 ?
> +    if stdenv.hostPlatform.system == "x86_64-linux" then pkgsi686Linux.virtualglLib else null,

@SuperSandro2000 Since you didn't comment on [pkgs/tools/admin/turbovnc/default.nix](https://github.com/NixOS/nixpkgs/pull/483842/files#diff-83402617f4e6d5f045d05776d5516faa62cafe8c7e54b651289ebc178ca389d0), I assume you're okay with not inlining more complex expressions to improve overriding.
