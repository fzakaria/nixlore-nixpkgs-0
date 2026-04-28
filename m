From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roswell: 24.10.115 -> 26.02.116
Date: Tue, 28 Apr 2026 19:44:36 +0000
Message-ID: <512574.rc3156752535@nixpkgs.nixlore.dev>
In-Reply-To: <512574.rc3156685267@nixpkgs.nixlore.dev>
References: <512574@nixpkgs.nixlore.dev> <512574.rc3156685267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512574#discussion_r3156752535
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roswell/package.nix b/pkgs/by-name/ro/roswell/package.nix
> @@ -25,6 +26,11 @@ stdenv.mkDerivation (finalAttrs: {
>      # it can be consistently overwritten. Using the command line
>      # argument in the wrapper did not work.
>      ./0001-get-image-from-environment.patch
> +    (fetchpatch {
> +      name = "fix-declaration-definition-in-cmd-run";
> +      url = "https://github.com/roswell/roswell/commit/bae37247f1aa2e87298f1f6fa872086cf3d58763.patch";
> +      hash = "sha256-+aLFgOLeStI3ZAhJ2jFxkCkcIMFxBZAe7DcYeXFHjKc=";
> +    })

Bumping fixes it. I don't know why I didn't notice that first.
