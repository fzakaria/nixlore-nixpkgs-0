From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] leanPackages.lean4: 4.29.0 -> 4.30.0
Date: Fri, 24 Apr 2026 12:40:31 +0000
Message-ID: <511524.rc3137731546@nixpkgs.nixlore.dev>
In-Reply-To: <511524.patch.bdea40b4edb9@nixpkgs.nixlore.dev>
References: <511524@nixpkgs.nixlore.dev> <511524.patch.bdea40b4edb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511524#discussion_r3137731546
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lean-modules/update.sh b/pkgs/development/lean-modules/update.sh
> @@ -37,47 +25,75 @@ if [ "$manifest_deps" != "$known_deps" ]; then
> [...]
> +    sed -i -E "s|version = \"[^\"]*\";|version = \"${version}\";|" "$file"
> +    if grep -q 'rev = "' "$file"; then
> +      sed -i -E "s|rev = \"[^\"]*\";|rev = \"${rev}\";|" "$file"
> +    else
> +      sed -i -E "s|tag = \"[^\"]*\";|rev = \"${rev}\";|" "$file"
> +    fi
> +  fi
> +  sed -i "0,/hash = \"sha256-[^\"]*\"/{s||hash = \"$FAKE\"|}" "$file"

Maybe we can easily dedupe those seds without to much complication?
