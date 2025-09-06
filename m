From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] llvmPackages_{12,13,14,15,16,17}: drop
Date: Sat, 06 Sep 2025 17:34:37 +0000
Message-ID: <440273.rc2328010207@nixpkgs.nixlore.dev>
In-Reply-To: <440273.rc2326749011@nixpkgs.nixlore.dev>
References: <440273@nixpkgs.nixlore.dev> <440273.rc2326749011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440273#discussion_r2328010207
X-GitHub-Login: emilazy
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

There’s a lot of stuff like this in the LLVM packaging already; a whole bunch of `# TODO: fix with mass rebuild` stuff that nobody ever got around to. Also things like `monorepoSrc` being treated conditionally when I think it is always used these days. I think it makes most sense for someone to go over that stuff in one pass on `staging` at a later point.
