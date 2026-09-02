From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.hindsight-api: init at 0.8.4
Date: Wed, 02 Sep 2026 01:34:28 +0000
Message-ID: <544604.rc3909951404@nixpkgs.nixlore.dev>
In-Reply-To: <544604.patch.f2fb02908233@nixpkgs.nixlore.dev>
References: <544604@nixpkgs.nixlore.dev> <544604.patch.f2fb02908233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544604#discussion_r3909951404
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hindsight-api-slim/default.nix b/pkgs/development/python-modules/hindsight-api-slim/default.nix
> @@ -0,0 +1,260 @@
> [...]
> +
> +# Workaround for a transient nixpkgs master issue: pandas-stubs 3.0.3.260530
> +# uses generator-based pytest.mark.parametrize, which pytest 9.1 turns into a
> +# collection-time error. That breaks pdfplumber's nativeCheckInputs, which
> +# breaks the markitdown -> hindsight-api-slim chain. We disable pdfplumber's
> +# check in our closure only. Drop this whole `let` block (and the pdfplumber
> +# arg), and switch the `dependencies` entry back to `markitdown`, once
> +# pandas-stubs is fixed in nixpkgs.

Is there a bug or PR for this?
