From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beam26Packages.rebar3: 3.25.1 -> 3.26.0
Date: Wed, 14 Jan 2026 18:16:10 +0000
Message-ID: <479382.rc2691535727@nixpkgs.nixlore.dev>
In-Reply-To: <479382@nixpkgs.nixlore.dev>
References: <479382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479382#discussion_r2691535727
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/rebar3/rebar-deps.nix b/pkgs/development/tools/build-managers/rebar3/rebar-deps.nix
> @@ -11,7 +11,7 @@ in
>  }:
>  let
>    self = packages // (overrides self packages);
> -  packages = {
> +  packages = with self; {

this `self` is ignored by Nix, because `builder` and `fetchHex` are already taken from the outer scope
