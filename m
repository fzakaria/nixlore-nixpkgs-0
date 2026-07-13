From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mole-cleaner: 1.31.0 -> 1.46.0
Date: Mon, 13 Jul 2026 20:15:52 +0000
Message-ID: <541583.rc3573840334@nixpkgs.nixlore.dev>
In-Reply-To: <541583.patch.fa5a848cf648@nixpkgs.nixlore.dev>
References: <541583@nixpkgs.nixlore.dev> <541583.patch.fa5a848cf648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541583#discussion_r3573840334
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mole-cleaner/package.nix b/pkgs/by-name/mo/mole-cleaner/package.nix
> @@ -39,59 +57,71 @@ buildGoModule (finalAttrs: {
> [...]
> +
> +  checkPhase = ''
> +    runHook preCheck
> +    mkdir -p "$TMPDIR/mole-test-bin"
> +    ln -s ${duForTests} "$TMPDIR/mole-test-bin/du"
> +    PATH="$TMPDIR/mole-test-bin:$PATH" go test ./...
> +    runHook postCheck
>    '';

This custom `checkPhase` overrides `buildGoModule`’s default test setup but drops the `GOFLAGS` adjustment that removes `-trimpath` for tests. `buildGoModule` does this to avoid tests failing when they rely on test assets/paths; consider keeping the same behavior here before running `go test`.
