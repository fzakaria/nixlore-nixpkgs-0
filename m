From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/tests/strings.sh: accept Nix and Lix error wording
Date: Thu, 15 Oct 2026 00:36:51 +0000
Message-ID: <574183.rc4277772641@nixpkgs.nixlore.dev>
In-Reply-To: <574183.rc4277398069@nixpkgs.nixlore.dev>
References: <574183@nixpkgs.nixlore.dev> <574183.rc4277398069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574183#discussion_r4277772641
X-GitHub-Login: RaitoBezarius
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

Done.
