From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/types: submodule fix description with freeformType
Date: Tue, 16 Sep 2025 15:52:23 +0000
Message-ID: <443134.rc2352956020@nixpkgs.nixlore.dev>
In-Reply-To: <443134.rc2352155699@nixpkgs.nixlore.dev>
References: <443134@nixpkgs.nixlore.dev> <443134.rc2352155699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443134#discussion_r2352956020
X-GitHub-Login: MattSturgeon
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



> The `descriptionClass` `null` (current default) would just always add paranthesis brackets and nothing else.
> [...] it didnt change the description class earlier.

Ah, this is reasonable. I hadn't considered that the default class would result in `optionDescriptionPhrase` unconditionally adding parentheses. I think that is fine.

> Maybe this is solving a different issue if at all?

Agreed.

> the `let docsEval` binding must be moved into a higher scope for that.

Yes, that's a strong enough reason not do do that. While the eval itself would still be lazy, its thunk would always be allocated if moved to a higher scope.
