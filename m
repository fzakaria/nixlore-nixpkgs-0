From: "twstagg" <twstagg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trios: init at 1.7.0
Date: Tue, 10 Nov 2026 21:57:55 +0000
Message-ID: <581925.rc4531047749@nixpkgs.nixlore.dev>
In-Reply-To: <581925.rc4528171037@nixpkgs.nixlore.dev>
References: <581925@nixpkgs.nixlore.dev> <581925.rc4528171037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581925#discussion_r4531047749
X-GitHub-Login: twstagg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trios/package.nix b/pkgs/by-name/tr/trios/package.nix
> @@ -0,0 +1,215 @@
> [...]
> +        # GitHub prerelease, which nix-update already skips; anchoring the
> +        # pattern to three components additionally pins the tag shape, so a tag
> +        # in some other format cannot be picked up.
> +        extraArgs = [ "--version-regex=^(\\d+\\.\\d+\\.\\d+)$" ];
> +      })
> +
> +      (
> +        (_experimental-update-script-combinators.copyAttrOutputToFile "trios.pubspecSource" ./pubspec.lock.json)

Same reason as the `pubspec.lock.json` thread: pub2nix needs it at eval time. `passthru.pubspecSource` is what shows it is not a second source of truth. It regenerates the committed file from the tarball, and the update script overwrites the committed copy with that output. Re-checked just now: `nix-build -A trios.passthru.pubspecSource` and `fetch-git-hashes.py --input pkgs/by-name/tr/trios/pubspec.lock.json` both produce output identical to the committed files.
