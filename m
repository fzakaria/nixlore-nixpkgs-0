From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pana: init at 0.23.10
Date: Fri, 27 Feb 2026 12:17:41 +0000
Message-ID: <491086.rc2864068816@nixpkgs.nixlore.dev>
In-Reply-To: <491086.patch.888f99c271da@nixpkgs.nixlore.dev>
References: <491086@nixpkgs.nixlore.dev> <491086.patch.888f99c271da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491086#discussion_r2864068816
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pana/update.nix b/pkgs/by-name/pa/pana/update.nix
> @@ -0,0 +1,58 @@
> [...]
> +      fi
> +
> +      # Convert to JSON
> +      yq -o=json . pubspec.lock > "$package_dir/pubspec.lock.json"
> +    }
> +
> +    main() {
> +      old_version="''${UPDATE_NIX_OLD_VERSION:-$(get_version)}"

```suggestion
      old_version="''${UPDATE_NIX_OLD_VERSION:-$(nix-instantiate --raw --eval --strict -A "pana.version")}"
```

Non-blocking: but would be great for performance, one less need for a function and forces strict typing.
