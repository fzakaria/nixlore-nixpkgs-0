From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_xanmod: customize update commit body
Date: Fri, 19 Sep 2025 15:03:10 +0000
Message-ID: <442579.rc2363218293@nixpkgs.nixlore.dev>
In-Reply-To: <442579.rc2363206881@nixpkgs.nixlore.dev>
References: <442579@nixpkgs.nixlore.dev> <442579.rc2363206881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442579#discussion_r2363218293
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/update-xanmod.sh b/pkgs/os-specific/linux/kernel/update-xanmod.sh
> @@ -87,3 +87,14 @@ update_variant() {
> [...]
> +COMMIT_BODY="
> +- Changelog: https://dl.xanmod.org/changelog/${NEW_VERSION%.*}/ChangeLog-$NEW_VERSION-xanmod1.gz
> +- Diff: https://gitlab.com/xanmod/linux/-/compare/$OLD_VERSION-xanmod1..$NEW_VERSION-xanmod1?from_project_id=51590166
> +"
> +
> +jq -n --arg commitBody "$COMMIT_BODY" '[{
> +  commitBody: $commitBody
> +}]'

That's even better, thanks!
