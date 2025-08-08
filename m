From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/eval: reduce closure size
Date: Fri, 08 Aug 2025 19:39:17 +0000
Message-ID: <431769.rc2263855694@nixpkgs.nixlore.dev>
In-Reply-To: <431769.patch.5c697b8aea5b@nixpkgs.nixlore.dev>
References: <431769@nixpkgs.nixlore.dev> <431769.patch.5c697b8aea5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431769#discussion_r2263855694
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/default.nix b/ci/eval/compare/default.nix
> @@ -122,7 +122,7 @@ let
>  in
>  runCommand "compare"
>    {
> -    nativeBuildInputs = [
> +    nativeBuildInputs = map lib.getBin [

These kinda optimizations should probably be accompanied with a comment.

Same applies to other cases of `map getBin`.
