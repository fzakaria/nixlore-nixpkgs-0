From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.strings: init escapePythonBytes
Date: Mon, 10 Nov 2025 13:22:59 +0000
Message-ID: <458502.rc2510561564@nixpkgs.nixlore.dev>
In-Reply-To: <458502.rc2491005627@nixpkgs.nixlore.dev>
References: <458502@nixpkgs.nixlore.dev> <458502.rc2491005627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458502#discussion_r2510561564
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/default.nix b/ci/default.nix
> @@ -117,6 +117,14 @@ let
> [...]
> +          excludes = [
> +            # These are binary files. Without this next exclude pattern, they
> +            # would mistakenly be interpreted as text files, and
> +            # editorconfig-checker would complain that it can’t detect the
> +            # character encoding for some of them and that most of them don’t
> +            # end with a newline.
> +            "lib/byte-to-hex-table/??"
> +          ];

I just pushed a new version of this pull request that removes the `lib/byte-to-hex-table/??` files. As a result of that change, I also removed the changes to `ci/default.nix` since they are no longer needed.
