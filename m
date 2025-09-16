From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/types: submodule fix description with freeformType
Date: Tue, 16 Sep 2025 14:27:08 +0000
Message-ID: <443134.rc2352704125@nixpkgs.nixlore.dev>
In-Reply-To: <443134.rc2352164639@nixpkgs.nixlore.dev>
References: <443134@nixpkgs.nixlore.dev> <443134.rc2352164639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443134#discussion_r2352704125
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -1247,7 +1247,10 @@ let
>                let
>                  docsEval = base.extendModules { modules = [ noCheckForDocsModule ]; };
>                in
> -              docsEval._module.freeformType.description or name;
> +              if docsEval._module.freeformType ? description then

FreeformType can only be null or an option-type by definition and it should always exist.
