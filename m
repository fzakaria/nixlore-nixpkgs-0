From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: add missing deps to buildInputs
Date: Fri, 27 Feb 2026 11:45:14 +0000
Message-ID: <493604.rc2863942277@nixpkgs.nixlore.dev>
In-Reply-To: <493604.rc2853018391@nixpkgs.nixlore.dev>
References: <493604@nixpkgs.nixlore.dev> <493604.rc2853018391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493604#discussion_r2863942277
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anki/package.nix b/pkgs/by-name/an/anki/package.nix
> @@ -153,6 +153,8 @@ python3Packages.buildPythonApplication rec {
>    buildInputs = [
>      qt6.qtbase
>      qt6.qtsvg
> +    qt6.qtwebchannel

Very strange, I can't reproduce the build failure now :grimacing:

I've gotta assume I had something wrong in my methodology, but it was just typing `nix build '.#anki'` in my  nixpkgs checkout with this PR pulled in, and I was getting the same failure as hydra had.

Went I meant by "not check" is that the failure wasn't during the build phase, but for running tests, it's possible to configure a build to skip running checks...

But since anki sets `doCheck = true` for linux, you'd kinda have to go out of your way to disable them.
