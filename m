From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl: enable strictDeps, rework mirrorsFile
Date: Sat, 15 Aug 2026 12:38:24 +0000
Message-ID: <552662.rc3789368627@nixpkgs.nixlore.dev>
In-Reply-To: <552662.rc3786938347@nixpkgs.nixlore.dev>
References: <552662@nixpkgs.nixlore.dev> <552662.rc3786938347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552662#discussion_r3789368627
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
> @@ -44,6 +44,7 @@ let
>        strictDeps = true;
>        builder = ./write-mirror-list.sh;
>        preferLocalBuild = true;
> +      __structuredAttrs = true;

Using `nix eval --impure --json --expr 'with import ./. {}; hello.src.mirrorsFile'` to check, the CA output of the mirrors file no longer changes after the latest update.
