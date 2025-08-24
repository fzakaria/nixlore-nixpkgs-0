From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nmgui: init at 1.0.0
Date: Sun, 24 Aug 2025 08:31:54 +0000
Message-ID: <436160.rc2296568201@nixpkgs.nixlore.dev>
In-Reply-To: <436160.rc2296561597@nixpkgs.nixlore.dev>
References: <436160@nixpkgs.nixlore.dev> <436160.rc2296561597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436160#discussion_r2296568201
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nm/nmgui/package.nix b/pkgs/by-name/nm/nmgui/package.nix
> @@ -0,0 +1,119 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  python3,

@Sigmanificient found the issue documenting this: https://github.com/NixOS/nixpkgs/issues/211340
However, there is a bunch of complicated stuff in there, its probably not a super good resource for new contributors...

The TL;DR as far as i understood it: we need splicing because build-system vs dependencies can be different platforms. Adding python3.pkgs to those breaks on cross, because they don't get spliced.
