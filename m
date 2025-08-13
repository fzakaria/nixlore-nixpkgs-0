From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duckstation-unofficial: init at 0.1-9483
Date: Wed, 13 Aug 2025 04:28:13 +0000
Message-ID: <433242.rc2272036749@nixpkgs.nixlore.dev>
In-Reply-To: <433242.patch.fdbdc038adce@nixpkgs.nixlore.dev>
References: <433242@nixpkgs.nixlore.dev> <433242.patch.fdbdc038adce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433242#discussion_r2272036749
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/duckstation-unofficial/package.nix b/pkgs/by-name/du/duckstation-unofficial/package.nix
> @@ -0,0 +1,233 @@
> [...]
> +    postFetch = ''
> +      cd $out
> +      mkdir -p .nixpkgs-auxfiles/
> +      git rev-parse HEAD > .nixpkgs-auxfiles/git_hash
> +      git rev-parse --abbrev-ref HEAD | tr -d '\r\n' > .nixpkgs-auxfiles/git_branch
> +      git describe --dirty | tr -d '\r\n' > .nixpkgs-auxfiles/git_tag
> +      git log -1 --date=iso8601-strict --format=%cd > .nixpkgs-auxfiles/git_date
> +      find $out -name .git -print0 | xargs -0 rm -fr

Why not just use `gitMinimal` as a `nativeBuildInputs`?
