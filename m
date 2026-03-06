From: "KristijanZic" <KristijanZic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webdev: init at 3.8.1
Date: Fri, 06 Mar 2026 05:49:40 +0000
Message-ID: <491088.rc2893973331@nixpkgs.nixlore.dev>
In-Reply-To: <491088.rc2893224505@nixpkgs.nixlore.dev>
References: <491088@nixpkgs.nixlore.dev> <491088.rc2893224505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491088#discussion_r2893973331
X-GitHub-Login: KristijanZic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webdev/update.nix b/pkgs/by-name/we/webdev/update.nix
> @@ -0,0 +1,64 @@
> [...]
> +        dart pub get
> +      fi
> +
> +      # Convert to JSON
> +      yq -o=json . pubspec.lock > "${packageDir}/pubspec.lock.json"
> +    }
> +
> +    main

In theory we don't need any functions at all but it's a lot cleaner this way. You don't wanna go to the bottom of the script, then go back to the top to find generate_version, then go back to the bottom, then up etc.

It should be red like a book from top to bottom, that's why people do this in bash. And I'd like to keep it consistent with the feedback I got here: https://github.com/NixOS/nixpkgs/pull/491086 which is essentially the same script and it was scrutinised at length and we finally arrived to what I'm presenting in this PR as well. It's much easier for me to maintain scripts with more or less the same structure than to now make it all different.
