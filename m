From: "KristijanZic" <KristijanZic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pana: init at 0.23.10
Date: Tue, 24 Feb 2026 03:48:18 +0000
Message-ID: <491086.rc2844332567@nixpkgs.nixlore.dev>
In-Reply-To: <491086.rc2844084230@nixpkgs.nixlore.dev>
References: <491086@nixpkgs.nixlore.dev> <491086.rc2844084230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491086#discussion_r2844332567
X-GitHub-Login: KristijanZic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pana/update.nix b/pkgs/by-name/pa/pana/update.nix
> @@ -0,0 +1,60 @@
> [...]
> +      fi
> +
> +      # Convert to JSON
> +      yq -o=json . pubspec.lock > "$package_dir/pubspec.lock.json"
> +    }
> +
> +    main() {
> +      version=$(get_version)

I've implemented both the old version and pname but with fallback in case something changes or when I'm running the script outside that environment:
```
old_version="''${UPDATE_NIX_OLD_VERSION:-$(get_version)}"
```
```
pname="''${UPDATE_NIX_PNAME:-pana}"
```
