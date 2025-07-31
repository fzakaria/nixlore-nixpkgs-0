From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromGitHub: add archiveReproducibilityWorkaround option
Date: Thu, 31 Jul 2025 14:30:27 +0000
Message-ID: <428377.rc2245572470@nixpkgs.nixlore.dev>
In-Reply-To: <428377.rc2231687908@nixpkgs.nixlore.dev>
References: <428377@nixpkgs.nixlore.dev> <428377.rc2231687908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428377#discussion_r2245572470
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
> @@ -124,6 +143,95 @@ lib.makeOverridable (
> [...]
> +                t: .tree.sha[:7],
> +                P: [.parents[] | .sha] | join(" "),
> +                p: [.parents[] | .sha[:7]] | join(" "),
> +                an: .author.name,
> +                ae: .author.email,
> +                ai: .author.date, # man calls this "ISO 8601-like format", but we just use ISO 8601 provided by GitHub
> +                aI: .author.date,
> +                cn: .committer.name,

Yep, see above
