From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.files-to-prompt: Fix build
Date: Thu, 06 Nov 2025 14:14:28 +0000
Message-ID: <458441.rc2499123413@nixpkgs.nixlore.dev>
In-Reply-To: <458441.rc2490658405@nixpkgs.nixlore.dev>
References: <458441@nixpkgs.nixlore.dev> <458441.rc2490658405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458441#discussion_r2499123413
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/files-to-prompt/default.nix b/pkgs/development/python-modules/files-to-prompt/default.nix
> @@ -29,6 +30,15 @@ buildPythonPackage rec {
> [...]
>  
> +  patches = [
> +    (fetchpatch {
> +      # https://github.com/simonw/files-to-prompt/pull/47/
> +      name = "click820t.patch";
> +      url = "https://patch-diff.githubusercontent.com/raw/simonw/files-to-prompt/pull/47.patch";
> +      hash = "sha256-dZdag1UOz8M0zwRO5KNY/9WAqGxSaBal5dDX7EYn88k=";
> +    })

As for attribution, I would've probably just kept the "headers" of the patch and added a link to the PR and/or commit on GitHub for future reference. Skipping the test works as well, though! :)
