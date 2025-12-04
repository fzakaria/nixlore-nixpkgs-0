From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix nix-env eval in cross
Date: Thu, 04 Dec 2025 23:49:07 +0000
Message-ID: <467887.rc2590961094@nixpkgs.nixlore.dev>
In-Reply-To: <467887.patch.d613d20a1303@nixpkgs.nixlore.dev>
References: <467887@nixpkgs.nixlore.dev> <467887.patch.d613d20a1303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467887#discussion_r2590961094
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hydra/package.nix b/pkgs/by-name/hy/hydra/package.nix
> @@ -123,7 +123,7 @@ let
>          UUID4Tiny
>          XMLSimple
>          YAML
> -        (nix.libs.nix-perl-bindings or nix.perl-bindings)
> +        (nix.libs.nix-perl-bindings or nix.perl-bindings or null)

I don't like this, but making it throw here breaks evaluation.  I haven't really wrapped my head around why that is, when aliases typically throw.  Is it because it's throwing during instantiation and not during the meta check?
