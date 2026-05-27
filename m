From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/check-meta: route warnings through handleEvalIssue
Date: Wed, 27 May 2026 00:01:46 +0000
Message-ID: <523892.rc3307586233@nixpkgs.nixlore.dev>
In-Reply-To: <523892.patch.1a5c5140787f@nixpkgs.nixlore.dev>
References: <523892@nixpkgs.nixlore.dev> <523892.patch.1a5c5140787f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523892#discussion_r3307586233
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -675,7 +675,14 @@ let
> [...]
>          in
> -        warn msg acc;
> +        # Symmetric with `config.handleEvalIssue` for the error path: when the
> +        # consumer provides a `config.handleEvalWarning`, it owns the decision
> +        # of whether (and how) to surface the warning. Otherwise, fall back to
> +        # emitting via `lib.warn`.
> +        if config ? handleEvalWarning then
> +          builtins.seq (config.handleEvalWarning (warning.reason or "") msg) acc

Imo we should use the existing `config.handleEvalIssue` for this. You can reuse the code on line 663 then (ideally DRY).
