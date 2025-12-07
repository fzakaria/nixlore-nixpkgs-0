From: "sandydoo" <sandydoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devenv: fix build
Date: Sun, 07 Dec 2025 16:30:08 +0000
Message-ID: <468683.rc2596428123@nixpkgs.nixlore.dev>
In-Reply-To: <468683.rc2596346082@nixpkgs.nixlore.dev>
References: <468683@nixpkgs.nixlore.dev> <468683.rc2596346082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468683#discussion_r2596428123
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/devenv/package.nix b/pkgs/by-name/de/devenv/package.nix
> @@ -20,12 +20,16 @@ let
>    devenvNixVersion = "2.30.4";
>  
>    devenv_nix =
> -    (nixVersions.git.overrideSource (fetchFromGitHub {

- lazy trees + bug fixes for that
- de-restricted eval of flake inputs
- de-restricted file access in flakes
- additional logs to allow more detailed lorri-style IO tracking
- misc UX improvements, like flipped traces

We're making good progress towards being able to drop the lazy-trees patches and all the related bug fixes for that. That makes up the bulk of the changes and is the major driver of maintenance burden.
