From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flann: fix build with cmake4, modernize; dartsim: fix build on darwin
Date: Thu, 06 Nov 2025 08:36:58 +0000
Message-ID: <458755.rc2498016083@nixpkgs.nixlore.dev>
In-Reply-To: <458755.rc2497339522@nixpkgs.nixlore.dev>
References: <458755@nixpkgs.nixlore.dev> <458755.rc2497339522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458755#discussion_r2498016083
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flann/package.nix b/pkgs/by-name/fl/flann/package.nix
> @@ -72,6 +72,11 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = lib.optionals enablePython [ python3 ];
>  
> +  postPatch = lib.optionals stdenv.hostPlatform.isDarwin ''

Thank you! That is much cleaner. I applied the changes and added some modernization in a separate commit.
