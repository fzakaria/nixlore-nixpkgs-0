From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildLuarocksPackage: enable strictDeps by default
Date: Mon, 12 Jan 2026 17:07:38 +0000
Message-ID: <478031.rc2683149548@nixpkgs.nixlore.dev>
In-Reply-To: <478031.rc2680506825@nixpkgs.nixlore.dev>
References: <478031@nixpkgs.nixlore.dev> <478031.rc2680506825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478031#discussion_r2683149548
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/vim-clap/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/vim-clap/default.nix
> @@ -33,6 +33,8 @@ let
>      pname = "maple";
>      inherit version src meta;
>  
> +    strictDeps = false;

I think those are self-explanatory: without the flag it wouldnt build. I could ping the maintainers of d-seams and olympus but when they care about cross they shall realize the issue .
I've removed the strictDeps I had initally added to pacakges broken on master. Most of the added strictDeps = false are for lua/vim packages, for which I think the team is aware. I plan to fix some of these myself (rest-nvim ).
