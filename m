From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars: pin rev for unstable grammars
Date: Wed, 18 Feb 2026 11:18:33 +0000
Message-ID: <491704.rc2821772900@nixpkgs.nixlore.dev>
In-Reply-To: <491704.rc2821516214@nixpkgs.nixlore.dev>
References: <491704@nixpkgs.nixlore.dev> <491704.rc2821516214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491704#discussion_r2821772900
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix
> @@ -70,27 +73,30 @@ lib.mapAttrs' (
> [...]
>            fetch = lib.getAttr source.type {
>              github = fetchFromGitHub;
>              gitlab = fetchFromGitLab;
>              sourcehut = fetchFromSourcehut;
>              codeberg = fetchFromCodeberg;
>              # NOTE: include other types here as required
>            };
> +          rev = attrs.rev or source.ref or "v${attrs.version}";

I updated it so that unstable grammars must have a `rev` attribute, rather than parsing it from the URL. I think that's simpler.
