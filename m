From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_mlc:_3.9a_=E2=86=92_3.12?=
Date: Thu, 11 Dec 2025 19:55:49 +0000
Message-ID: <467387.rc2611886568@nixpkgs.nixlore.dev>
In-Reply-To: <467387.rc2611014842@nixpkgs.nixlore.dev>
References: <467387@nixpkgs.nixlore.dev> <467387.rc2611014842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467387#discussion_r2611886568
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ml/mlc/package.nix b/pkgs/by-name/ml/mlc/package.nix
> @@ -19,19 +20,22 @@ stdenv.mkDerivation rec {
> [...]
> +  passthru.tests.version = testers.testVersion {
> +    package = finalAttrs.finalPackage;
> +    command = "${finalAttrs.meta.mainProgram} --help";
> +    version = "v${finalAttrs.version}";
> +  };
>  
> -  meta = with lib; {
> +  meta = with lib; rec {

I've made this change (and I appreciate you taking a look at this PR!) but I think it's worth noting that the [contribution guidelines](https://github.com/NixOS/nixpkgs/blob/de578da2e1099044096a515ff2c5a4e5486ae291/CONTRIBUTING.md#syntax) discourage stylistic feedback for rules that are not yet incorporated into `CONTRIBUTING.md`:

> Any style choices not covered here but that can be expressed as general rules should be left at the discretion of the authors of changes and _not_ commented in reviews.
