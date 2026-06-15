From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocqPackages.mathcomp-analysis: update dependencies
Date: Mon, 15 Jun 2026 06:20:52 +0000
Message-ID: <530989.rc3411387433@nixpkgs.nixlore.dev>
In-Reply-To: <530989.patch.da9109b99c89@nixpkgs.nixlore.dev>
References: <530989@nixpkgs.nixlore.dev> <530989.patch.da9109b99c89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530989#discussion_r3411387433
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/mathcomp-analysis/default.nix b/pkgs/development/coq-modules/mathcomp-analysis/default.nix
> @@ -84,7 +84,10 @@ let
>      "classical" = [ ];
>      "reals" = [ "classical" ];
>      "experimental-reals" = [ "reals" ];
> -    "analysis" = [ "reals" ];
> +    "analysis" = [
> +      "reals"
> +      "real-closed"

I guess you want to depend on `mathcomp-real-closed`, since it is not a subpackage of analysis, this approach won't work. You need to add `mathcomp-real-closed` to the arguments at the top of the file and add it to `propagatedBuildInputs` below when package is `"analysis"`
