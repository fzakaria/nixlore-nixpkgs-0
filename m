From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] floorp-bin: 12.17.0 -> 12.17.2
Date: Tue, 08 Sep 2026 18:50:06 +0000
Message-ID: <559104.rc3961191037@nixpkgs.nixlore.dev>
In-Reply-To: <559104@nixpkgs.nixlore.dev>
References: <559104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559104#discussion_r3961191037
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/floorp-bin-unwrapped/update.sh b/pkgs/by-name/fl/floorp-bin-unwrapped/update.sh
> @@ -41,3 +43,14 @@ jq '
>      )
>    }
>  ' <<<"$release" > "$dirname/sources.json"
> +
> +if [ "$latestVersion" != "$currentVersion" ]; then
> +  git add "$dirname/sources.json"
> +  git commit -m "$pkgName: $currentVersion -> $latestVersion

Update script should not do this kind of thing.
Just use `nix-update --commit -u floorp-bin` instead.
