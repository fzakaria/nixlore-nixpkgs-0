From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] installIconsHook: init
Date: Sat, 01 Aug 2026 04:11:53 +0000
Message-ID: <527753.rc3694580816@nixpkgs.nixlore.dev>
In-Reply-To: <527753.patch.0d78c137dccc@nixpkgs.nixlore.dev>
References: <527753@nixpkgs.nixlore.dev> <527753.patch.0d78c137dccc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527753#discussion_r3694580816
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/installIconsHook/icon-install-hook.sh b/pkgs/by-name/in/installIconsHook/icon-install-hook.sh
> @@ -0,0 +1,342 @@
> [...]
> +  # 1. ask file what it is
> +  # 2. Discard everything before the null (the file path)
> +  local mimeType
> +  mimeType="$(set -o pipefail; file --mime-type -0F '' "$iconPath" | sed -z '1d')"
> +  local -r exit_code=$?
> +
> +  echo "$mimeType"
> +  return $exit_code

This should be enough I think.

```suggestion
  file -b --mime-type "$iconPath"
```
