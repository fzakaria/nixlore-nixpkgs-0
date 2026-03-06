From: "KristijanZic" <KristijanZic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mono_repo: init at 6.6.3
Date: Fri, 06 Mar 2026 05:20:47 +0000
Message-ID: <491085.rc2893885298@nixpkgs.nixlore.dev>
In-Reply-To: <491085.rc2893209661@nixpkgs.nixlore.dev>
References: <491085@nixpkgs.nixlore.dev> <491085.rc2893209661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491085#discussion_r2893885298
X-GitHub-Login: KristijanZic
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

I think removing the main from the top and putting it down without a function makes this much less readable. In bash main function and calling it at the end was adopted precisely for this reason and to improve readability. We bundle lines of code that make sense to go together in functions, one of them is main. Code should read like a book. You have a main function and then all the functions that it depends on go below, and then the functions that those depend on go below them etc.
