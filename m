From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.strings: init escapePythonBytes
Date: Tue, 04 Nov 2025 15:36:36 +0000
Message-ID: <458502.rc2491005627@nixpkgs.nixlore.dev>
In-Reply-To: <458502.patch.01960fc9ab49@nixpkgs.nixlore.dev>
References: <458502@nixpkgs.nixlore.dev> <458502.patch.01960fc9ab49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458502#discussion_r2491005627
X-GitHub-Login: wolfgangwalther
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

You should be able to create a local `.editorconfig` file in the relevant folder to tell the checker that these things are binary files. No need for an exclusion here, imho.
