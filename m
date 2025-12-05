From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] editline: fix cygwin build
Date: Fri, 05 Dec 2025 20:53:05 +0000
Message-ID: <468180.rc2593962063@nixpkgs.nixlore.dev>
In-Reply-To: <468180.rc2593463579@nixpkgs.nixlore.dev>
References: <468180@nixpkgs.nixlore.dev> <468180.rc2593463579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468180#discussion_r2593962063
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/editline/package.nix b/pkgs/by-name/ed/editline/package.nix
> @@ -37,6 +37,10 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    propagatedBuildInputs = lib.optional enableTermcap ncurses;
>  
> +  makeFlags = lib.optionals (stdenv.hostPlatform.isWindows || stdenv.hostPlatform.isCygwin) [

Tip: you can rebase this on top of the PR to master, and just make it recalculate the diff once `master` -> `staging` has happened.
