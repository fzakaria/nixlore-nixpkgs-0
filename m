From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.imageio: fix build, enable most tests
Date: Wed, 23 Jul 2025 17:00:18 +0000
Message-ID: <427800.rc2226175362@nixpkgs.nixlore.dev>
In-Reply-To: <427800.rc2226166949@nixpkgs.nixlore.dev>
References: <427800@nixpkgs.nixlore.dev> <427800.rc2226166949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427800#discussion_r2226175362
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imageio/default.nix b/pkgs/development/python-modules/imageio/default.nix
> @@ -41,11 +42,29 @@ buildPythonPackage rec {
> [...]
> +      (replaceVars ./0001-tests-switch-to-a-local-git-repository-by-default.patch {
> +        test_images = fetchFromGitHub {
> +          owner = "imageio";
> +          repo = "test_images";
> +          rev = "f676c96b1af7e04bb1eed1e4551e058eb2f14acd";
> +          leaveDotGit = true;
> +          hash = "sha256-Kh8DowuhcCT5C04bE5yJa2C+efilLxP0AM31XjnHRf4=";
> +        };

Yeah, I wondered whether to write a custom updater script, but then thought it wasn't going to be worth it based on frequency.
