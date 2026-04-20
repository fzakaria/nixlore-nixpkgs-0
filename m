From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/parse.nix: Fail on warning
Date: Mon, 20 Apr 2026 20:12:26 +0000
Message-ID: <511836.rc3113391503@nixpkgs.nixlore.dev>
In-Reply-To: <511836.rc3113096302@nixpkgs.nixlore.dev>
References: <511836@nixpkgs.nixlore.dev> <511836.rc3113096302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511836#discussion_r3113391503
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/parse.nix b/ci/parse.nix
> @@ -28,7 +28,15 @@ runCommand "nix-parse-${nix.name}"
> [...]
> +
> +    find . -type f -iname '*.nix' | xargs -P $(nproc) nix-instantiate --parse 2>&1 >/dev/null | {
> +      # We also check for any (deprecation) warnings printed in stdout because otherwise there is no chance at keeping
> +      # Nixpkgs free of them
> +      if grep "warning"; then
> +        echo "Failing due to warnings in stderr" >&2
> +        exit 1
> +      fi

Good enough for me, thanks for checking!
