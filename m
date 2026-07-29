From: "bitbloxhub" <bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sleek-todo: 2.0.14 -> 2.0.26
Date: Wed, 29 Jul 2026 16:31:56 +0000
Message-ID: <546160.rc3676253114@nixpkgs.nixlore.dev>
In-Reply-To: <546160.patch.5a9431baaf4f@nixpkgs.nixlore.dev>
References: <546160@nixpkgs.nixlore.dev> <546160.patch.5a9431baaf4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546160#discussion_r3676253114
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/sleek-todo/package.nix b/pkgs/by-name/sl/sleek-todo/package.nix
> @@ -30,6 +41,8 @@ let
>      mainProgram = "sleek-todo";
>      platforms = [
>        "x86_64-linux"
> +      "aarch64-linux"
> +      "aarch64-darwin"
>      ];
>    };
>    appimageContents = appimageTools.extract { inherit pname version src; };

Please replace with `finalAttrs.contents` in the `wrapType2` call, see https://github.com/NixOS/nixpkgs/pull/498806 and https://github.com/NixOS/nixpkgs/pull/545833.
