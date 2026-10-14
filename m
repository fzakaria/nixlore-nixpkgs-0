From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/tests/strings.sh: accept Nix and Lix error wording
Date: Wed, 14 Oct 2026 23:34:04 +0000
Message-ID: <574183.rc4277398069@nixpkgs.nixlore.dev>
In-Reply-To: <574183.patch.48cb3699170f@nixpkgs.nixlore.dev>
References: <574183@nixpkgs.nixlore.dev> <574183.patch.48cb3699170f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574183#discussion_r4277398069
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/strings.sh b/lib/tests/strings.sh
> @@ -42,19 +42,31 @@ expectSuccess() {
> [...]
> +    die "Error was $stderr, but none of these regexes matched: ${expectedErrorRegexes[*]}"
>  }
> 
> -expectFailure 'escapeShellArg /does-not-exist' "error: path '/does-not-exist' does not exist"
> +# Nix and Lix have different wording here.
> +expectFailure 'escapeShellArg /does-not-exist' \
> +    "error: path '/does-not-exist' does not exist" \
> +    "error: getting status of '/does-not-exist': No such file or directory"

This wording is also kinda very much subject to change.

Maybe better to check for "error:.*/does-not-exist" or something? Thats a bit more future-proof and probably achieves roughly the same coverage.
