From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] meta.problems: move unsupported platform support to meta.problems
Date: Fri, 31 Jul 2026 11:07:00 +0000
Message-ID: <545234.rc3689988406@nixpkgs.nixlore.dev>
In-Reply-To: <545234.patch.5794d7582be7@nixpkgs.nixlore.dev>
References: <545234@nixpkgs.nixlore.dev> <545234.patch.5794d7582be7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545234#discussion_r3689988406
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/problems.nix b/pkgs/stdenv/generic/problems.nix
> @@ -112,15 +126,77 @@ rec {
> [...]
> +            let
> +              allowUnsupportedSystem = config.allowUnsupportedSystem || envAllowUnsupportedSystem;
> +            in
> +            hostPlatform:
> +            let
> +              hasUnsupportedPlatform' = hasUnsupportedPlatform hostPlatform;
> +            in
> +            attrs: hasUnsupportedPlatform' attrs && !allowUnsupportedSystem;

Nit: if `allowUnsupportedSystem` is false, we can always avoid checking:
```nix
condition =
  config:
  if config.allowUnsupportedSystem || envAllowUnsupportedSystem then
    _: _: false
  else
    hasUnsupportedPlatform
```
