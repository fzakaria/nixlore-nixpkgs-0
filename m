From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gvisor: make the package updateable by nixpkgs-update
Date: Mon, 21 Sep 2026 15:38:12 +0000
Message-ID: <565284.rc4063727862@nixpkgs.nixlore.dev>
In-Reply-To: <565284.patch.3436c8f4debd@nixpkgs.nixlore.dev>
References: <565284@nixpkgs.nixlore.dev> <565284.patch.3436c8f4debd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565284#discussion_r4063727862
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gv/gvisor/update.sh b/pkgs/by-name/gv/gvisor/update.sh
> @@ -0,0 +1,46 @@
> [...]
> +# from ${version} and must be looked up separately.
> +latest_rev=$(
> +  curl "${curl_args[@]}" "https://api.github.com/repos/$repo/branches/go" \
> +    | jq -r '.commit.sha'
> +)
> +
> +current_version=$(sed -n 's|^[[:space:]]*version = "\([^"]*\)";|\1|p' "$package_file")
> +current_rev=$(sed -n 's|^[[:space:]]*rev = "\([^"]*\)";|\1|p' "$package_file")

This is borderline unreadable. Personally I'd use PCRE regex with lookbehind, although it's debatable whether that is more readable.
```suggestion
current_version=$(grep -oP '(?<=version = ")[^"]*' "$package_file")
current_rev=$(grep -oP '(?<=rev = ")[^"]*' "$package_file")
```
How does `nix-update` itself determine these values? Might be worth mirroring the behavior or maybe even reuse code.
