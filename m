From: "bpeetz" <bpeetz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manim-slides: 5.5.1 -> 5.5.2
Date: Sat, 15 Nov 2025 15:23:36 +0000
Message-ID: <440983.rc2529954912@nixpkgs.nixlore.dev>
In-Reply-To: <440983.rc2529460558@nixpkgs.nixlore.dev>
References: <440983@nixpkgs.nixlore.dev> <440983.rc2529460558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440983#discussion_r2529954912
X-GitHub-Login: bpeetz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manim-slides/default.nix b/pkgs/development/python-modules/manim-slides/default.nix
> @@ -72,26 +78,43 @@ buildPythonPackage rec {
> [...]
> -    manim
> -  ]
> -  ++ lib.lists.optional (!withGui) ipython
> -  ++
> -    lib.lists.optional withGui
> -      # dependency of qtpy (could also be pyqt5)
> -      pyqt6;
> +  optional-dependencies = lib.fix (self: {

Yes that would probably be a lighter solution. I didn't think about it, as I personally dislike relying on `rec` in general.

The performance slowdown should be quite small though.
