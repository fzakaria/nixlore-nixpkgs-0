From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: claude-code: CLAUDE_CODE_CERT_STORE=system breaks TLS on darwin (UNABLE_TO_GET_ISSUER_CERT_LOCALLY)
Date: Tue, 27 Oct 2026 19:21:07 +0000
Message-ID: <579204.c6451392960@nixpkgs.nixlore.dev>
In-Reply-To: <579204@nixpkgs.nixlore.dev>
References: <579204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/579204#issuecomment-6451392960
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. I don't think we should regress to bundled certs. We can teach the claude wrapper to honor `NIX_SSL_CERT_FILE`. E.g.:
>        ```
>        wrapProgramShell "$out/bin/claude" --run ${lib.escapeShellArg ''
>          if [ -z "''${NODE_EXTRA_CA_CERTS:-}" ] && [ -n "''${NIX_SSL_CERT_FILE:-}" ]; then
>            export NODE_EXTRA_CA_CERTS="$NIX_SSL_CERT_FILE"
>          fi
>        ''
>        ```

This doesn't work with `makeBinaryWrapper`. I've used what it resolves to instead in https://github.com/NixOS/nixpkgs/pull/579756
