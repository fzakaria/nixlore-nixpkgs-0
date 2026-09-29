From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] macaulay2: various cleanups
Date: Tue, 29 Sep 2026 19:06:46 +0000
Message-ID: <568020.rc4137279408@nixpkgs.nixlore.dev>
In-Reply-To: <568020.patch.9b23bda887f0@nixpkgs.nixlore.dev>
References: <568020@nixpkgs.nixlore.dev> <568020.patch.9b23bda887f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568020#discussion_r4137279408
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/macaulay2/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/macaulay2/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +}:
> +vimUtils.buildVimPlugin {
> +  pname = "macaulay2";
> +  inherit (macaulay2) version;
> +
> +  src = fetchFromGitHub {
> +    inherit (macaulay2.src) repo owner tag;
> +    rootDir = "M2/Macaulay2/editors/vim";

Can't we just inherit the entire `macaulay2.src` and then set `sourceRoot`? In the theoretical future, this would also inherit `fetchSubmodules`
