From: "KristijanZic" <KristijanZic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pana: init at 0.23.10
Date: Fri, 27 Feb 2026 12:31:53 +0000
Message-ID: <491086.rc2864123515@nixpkgs.nixlore.dev>
In-Reply-To: <491086.rc2864068816@nixpkgs.nixlore.dev>
References: <491086@nixpkgs.nixlore.dev> <491086.rc2864068816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491086#discussion_r2864123515
X-GitHub-Login: KristijanZic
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

Well, @qzylinra wanted me to do this:
https://github.com/NixOS/nixpkgs/pull/491086#issuecomment-3937793698

What do you think about this?
`nix-instantiate --raw --eval --strict -A pana.version`
`--raw` will would give me `n.n.n` as opposed to `"n.n.n"` 

I'm asking both of you now. I need pros and cons.
