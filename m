From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/types: submodule fix description with freeformType
Date: Tue, 16 Sep 2025 15:46:06 +0000
Message-ID: <443134.rc2352939740@nixpkgs.nixlore.dev>
In-Reply-To: <443134.rc2352155699@nixpkgs.nixlore.dev>
References: <443134@nixpkgs.nixlore.dev> <443134.rc2352155699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443134#discussion_r2352939740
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
> +                "open ${name} of ${docsEval._module.freeformType.description}"

I wouldnt do that because: 

the let docsEval binding must be moved into a higher scope for that. 
The descriptionClass null (current default) would just always add paranthesis brackets and nothing else.

But i am also a bit clueless what the correct approach is.  it didnt change the description class earlier. Maybe this is solving a different issue if at all?
