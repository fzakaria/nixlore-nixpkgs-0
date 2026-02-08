From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ci: module maintainer review requests; nixos/modules: init `meta.teams`
Date: Sun, 08 Feb 2026 07:23:20 +0000
Message-ID: <488014.rc2778736508@nixpkgs.nixlore.dev>
In-Reply-To: <488014.patch.7fe44998ab73@nixpkgs.nixlore.dev>
References: <488014@nixpkgs.nixlore.dev> <488014.patch.7fe44998ab73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488014#discussion_r2778736508
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/maintainers.nix b/ci/eval/compare/maintainers.nix
> @@ -13,6 +13,17 @@ let
>      config.allowAliases = false;
>    };
>  
> +  nixpkgsRoot = toString ../.. + "/";

I might be wrong, but isn't that `ci/`, and not the nixpkgs root? Right above this statement is `pkgs = import ../../..`. I think we should have a single (correct) path to the nixpkgs root and use it for both the import statement and `moduleMeta`.
