From: "KristijanZic" <KristijanZic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pana: init at 0.23.10
Date: Sun, 01 Mar 2026 08:52:44 +0000
Message-ID: <491086.rc2868671221@nixpkgs.nixlore.dev>
In-Reply-To: <491086.rc2868666815@nixpkgs.nixlore.dev>
References: <491086@nixpkgs.nixlore.dev> <491086.rc2868666815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491086#discussion_r2868671221
X-GitHub-Login: KristijanZic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pana/update.nix b/pkgs/by-name/pa/pana/update.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +      # Generate lockfile because it's not included in the source
> +      if ! test -f pubspec.lock; then
> +        dart pub get
> +      fi
> +
> +      # Convert to JSON
> +      yq -o=json . pubspec.lock > "${packageDir}/pubspec.lock.json"

It's in the `let in` block `packageDir = toString ./.;` of the `update.nix`
I found this to be working the best :man_shrugging: .
