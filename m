From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tests.overriding: refactor and allow non-bool expected value
Date: Thu, 30 Oct 2025 18:25:46 +0000
Message-ID: <456848.rc2479099927@nixpkgs.nixlore.dev>
In-Reply-To: <456848.rc2477973741@nixpkgs.nixlore.dev>
References: <456848@nixpkgs.nixlore.dev> <456848.rc2477973741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456848#discussion_r2479099927
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/overriding.nix b/pkgs/test/overriding.nix
> @@ -309,14 +309,34 @@ let
> [...]
> +    echo "ERROR: tests.overriding: Encountering failed tests." >&2
> +    for testName in "''${!testResults[@]}"; do
> +      if [[ -z "''${testResults[$testName]}" ]]; then
> +        echo "- $testName" >&2
> +      fi
> +    done
> +    echo "To inspect the expected and actual result, " >&2
> +    echo "  evaluate tests.overriding.failures (for failed tests) or tests.overriding.tests.\''${testName} (for any test)." >&2

That's a lot cleaner. Thank you!
