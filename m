From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mono_repo: init at 6.6.3
Date: Fri, 06 Mar 2026 01:16:43 +0000
Message-ID: <491085.rc2893209661@nixpkgs.nixlore.dev>
In-Reply-To: <491085.patch.520cd2c1b207@nixpkgs.nixlore.dev>
References: <491085@nixpkgs.nixlore.dev> <491085.patch.520cd2c1b207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491085#discussion_r2893209661
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mono_repo/update.nix b/pkgs/by-name/mo/mono_repo/update.nix
> @@ -0,0 +1,61 @@
> [...]
> +        dart pub get
> +      fi
> +
> +      # Convert to JSON
> +      yq -o=json . pubspec.lock > "${packageDir}/pubspec.lock.json"
> +    }
> +
> +    main

```suggestion
    old_version="''${UPDATE_NIX_OLD_VERSION:-$(get_version)}"
    nix-update "$pname" --version stable --version-regex "$pname-v([0-9.]+(:?\\+[0-9]+)?)"
    new_version=$(get_version)
    if [[ "$new_version" == "$old_version" ]]; then
      exit 0
    fi
    generate_lockfile
```
