From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] llvmPackages_{12,13,14,15,16,17}: drop
Date: Sun, 07 Sep 2025 09:20:56 +0000
Message-ID: <440273.rc2328591254@nixpkgs.nixlore.dev>
In-Reply-To: <440273.rc2326749011@nixpkgs.nixlore.dev>
References: <440273@nixpkgs.nixlore.dev> <440273.rc2326749011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440273#discussion_r2328591254
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/lldb/default.nix b/pkgs/development/compilers/llvm/common/lldb/default.nix
> @@ -149,7 +142,7 @@ stdenv.mkDerivation (
>      ++ lib.optionals (lib.versionAtLeast release_version "18" && enableManpages) [
>        python3.pkgs.myst-parser
>      ]
> -    ++ lib.optionals (lib.versionAtLeast release_version "14") [
> +    ++ [
>        ninja
>      ];

Yeah, I saw those, and that sort of thing is the reason I try in reviews of rebuild-avoiding PRs to get a commitment to cleaning them up on staging as soon as the PR makes its way there.  Admittedly the situation is a bit different here though, where a lot of them are being removed as well, and there's a legitimate reason to aim for 0 rebuilds, rather than just impatience.
