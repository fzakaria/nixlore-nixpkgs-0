From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_xanmod: customize update commit body
Date: Fri, 19 Sep 2025 14:59:26 +0000
Message-ID: <442579.rc2363206881@nixpkgs.nixlore.dev>
In-Reply-To: <442579.patch.1c4f1acc3cd6@nixpkgs.nixlore.dev>
References: <442579@nixpkgs.nixlore.dev> <442579.patch.1c4f1acc3cd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442579#discussion_r2363206881
X-GitHub-Login: alyssais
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

You can actually just do `'[$ARGS.named]'`.  Up to you which you prefer. :)
