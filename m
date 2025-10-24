From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.mirage-ptime: 5.1.0 -> 5.2.0
Date: Fri, 24 Oct 2025 13:58:28 +0000
Message-ID: <455179.rc2460626769@nixpkgs.nixlore.dev>
In-Reply-To: <455179.rc2460568633@nixpkgs.nixlore.dev>
References: <455179@nixpkgs.nixlore.dev> <455179.rc2460568633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455179#discussion_r2460626769
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/http-mirage-client/default.nix b/pkgs/development/ocaml-modules/http-mirage-client/default.nix
> @@ -12,15 +12,19 @@
> [...]
> +  __darwinAllowLocalNetworking = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "robur-coop";
> +    repo = "http-mirage-client";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-p+EWYjN2L6cDEAU3qARABIuKj/T6jHWagVlUzPTLBAc=";
>    };

this is probably another case of how personal preference (which vary from maintainer to maintainer) affects code ;)

imho `fetchFromGitHub` "look nicer" because it splits how the tarball url is constructed (https://github.com/NixOS/nixpkgs/blob/782ff9ddff7d46d2b25ae7fe7252f20f79eff8e4/pkgs/build-support/fetchgithub/default.nix#L136L146) instead of a single line of long string

functionality wise fetching gh archive tarball vs tbz is basically the same

but if you prefer the tbz approach we can stick with it
