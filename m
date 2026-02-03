From: "Qyriad" <Qyriad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add pname and version
Date: Tue, 03 Feb 2026 14:02:30 +0000
Message-ID: <486470.rc2759248646@nixpkgs.nixlore.dev>
In-Reply-To: <486470.patch.868165d920bd@nixpkgs.nixlore.dev>
References: <486470@nixpkgs.nixlore.dev> <486470.patch.868165d920bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486470#discussion_r2759248646
X-GitHub-Login: Qyriad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
> @@ -4,6 +4,8 @@ let
>  
>      argsStdenv@{
>        name ? "stdenv",
> +      pname ? name,
> +      version ? lib.trivial.version,

**Non-blocking**: using `lib.trivial.version` for stdenv's version is an interesting choice. Not necessarily one I disagree with, but I wonder if `cc.version` would be a better choice, *if* we have a C compiler. For `noCC` stdenvs I can't think of anything better than `lib.trivial.version`, so maybe that's the best choice after all.
