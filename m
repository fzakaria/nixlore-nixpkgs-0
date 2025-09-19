From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_xanmod: customize update commit body
Date: Fri, 19 Sep 2025 12:57:56 +0000
Message-ID: <442579.rc2362804603@nixpkgs.nixlore.dev>
In-Reply-To: <442579.patch.1c4f1acc3cd6@nixpkgs.nixlore.dev>
References: <442579@nixpkgs.nixlore.dev> <442579.patch.1c4f1acc3cd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442579#discussion_r2362804603
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/update-xanmod.sh b/pkgs/os-specific/linux/kernel/update-xanmod.sh
> @@ -87,3 +87,18 @@ update_variant() {
> [...]
> +"
> +
> +COMMIT_BODY_JSON=$(echo "$COMMIT_BODY" | jq -R -s -c)
> +
> +cat <<EOF
> +[{
> +    "commitBody": $COMMIT_BODY_JSON
> +}]

Why not generate this part with jq too?
