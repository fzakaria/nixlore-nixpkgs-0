From: "caverav" <caverav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/check-meta: route warnings through handleEvalIssue
Date: Wed, 27 May 2026 06:34:44 +0000
Message-ID: <523892.rc3308897082@nixpkgs.nixlore.dev>
In-Reply-To: <523892.rc3298405048@nixpkgs.nixlore.dev>
References: <523892@nixpkgs.nixlore.dev> <523892.rc3298405048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523892#discussion_r3308897082
X-GitHub-Login: caverav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -675,7 +675,14 @@ let
> [...]
>              + lib.optionalString (!inHydra && warning.remediation != "") " ${warning.remediation}";
>          in
> -        warn msg acc;
> +        # Symmetric with `config.handleEvalIssue` for the error path: when the
> +        # consumer provides a `config.handleEvalWarning`, it owns the decision
> +        # of whether (and how) to surface the warning. Otherwise, fall back to
> +        # emitting via `lib.warn`.
> +        if config ? handleEvalWarning then

yeah you're right, maybe it's better to have every problem handled centrally via `config.handleEvalIssue` and nothing more, following @infinisil idea.
