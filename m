From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manticoresearch: 6.2.12 -> 15.1.0, add columnar
Date: Sun, 02 Nov 2025 02:18:17 +0000
Message-ID: <451922.rc2484101008@nixpkgs.nixlore.dev>
In-Reply-To: <451922.patch.82e93700b933@nixpkgs.nixlore.dev>
References: <451922@nixpkgs.nixlore.dev> <451922.patch.82e93700b933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451922#discussion_r2484101008
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/manticoresearch/package.nix b/pkgs/by-name/ma/manticoresearch/package.nix
> @@ -52,16 +37,61 @@ let
> [...]
> +      rev = "cf11f758e2532161c9e21c3ec2461b0fafb15853";
> +      hash = "sha256-oXn6YowOg+9jaXXSX1fggkgE9o9xZ4hlmrpdpEHot68=";
> +    };
> +    nativeBuildInputs = [ cmake ];
> +    cmakeBuildDir = "build_dir"; # Avoid conflicts with the pre-existing `BUILD` file on case-insensitive FS
> +    cmakeFlags = [
> +      # Fix the build with CMake 4.
> +      "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"

same here
