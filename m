From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akeyless: init at 1.143.0
Date: Tue, 27 Oct 2026 20:22:56 +0000
Message-ID: <518105.rc4393712504@nixpkgs.nixlore.dev>
In-Reply-To: <518105.patch.3679c4038a97@nixpkgs.nixlore.dev>
References: <518105@nixpkgs.nixlore.dev> <518105.patch.3679c4038a97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518105#discussion_r4393712504
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ak/akeyless/update.sh b/pkgs/by-name/ak/akeyless/update.sh
> @@ -0,0 +1,73 @@
> [...]
> +  exit 0
> +fi
> +
> +# Fetch hashes by downloading the actual binaries.
> +# We do this for all platforms (not just Linux) because converting the hex hashes
> +# from the Homebrew formula via `nix hash convert` can produce a subtly wrong value —
> +# Nix and Homebrew may hash the same file differently, and the URL may have been
> +# re-served since the formula was pinned.

This reasoning is incorrect. A SHA-256 is the same whoever computes it, and `nix hash convert` only changes the encoding (hex to SRI). In fact, the formula's `sha256` values match upstream's `SHA256SUMS`. The real problem is the second part ("the URL may have been re-served"), and it only exists because the URLs aren't versioned.

There's also a race: the version comes from the formula, but the binaries are downloaded from "latest" URLs, so the two can disagree.

With versioned URLs, there's no need to download ~200 MB per platform: each release folder has a `SHA256SUMS` file.
