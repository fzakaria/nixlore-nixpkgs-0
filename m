From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lean4: pin cmake deps via cmake-content.json; add updateScript
Date: Wed, 01 Jul 2026 22:01:28 +0000
Message-ID: <537536.rc3509278007@nixpkgs.nixlore.dev>
In-Reply-To: <537536.rc3509256794@nixpkgs.nixlore.dev>
References: <537536@nixpkgs.nixlore.dev> <537536.rc3509256794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537536#discussion_r3509278007
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lean4/makeCmakeContentDeps.nix b/pkgs/by-name/le/lean4/makeCmakeContentDeps.nix
> @@ -0,0 +1,199 @@
> [...]
> +    Extra cmake flags for the download configure (merged after the package's).
> +  */
> +  cmakeFlags ? [ ],
> +}:
> +package.overrideAttrs (
> +  old:
> +  let
> +    pname = old.pname or package.pname or "package";

I even wanted to hear more experienced people.

I think going into the reducer route would be the best. 

Doing it similar how pnpm doesn't fit because it needs the dependencies and the project configuration to go, hooks can't take the derivation itself as parameter.
