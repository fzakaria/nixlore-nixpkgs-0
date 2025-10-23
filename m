From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] julia_112{,-bin}: init at 1.12.1
Date: Thu, 23 Oct 2025 08:11:32 +0000
Message-ID: <450240.rc2454290848@nixpkgs.nixlore.dev>
In-Reply-To: <450240.patch.7aa6e24987f1@nixpkgs.nixlore.dev>
References: <450240@nixpkgs.nixlore.dev> <450240.patch.7aa6e24987f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450240#discussion_r2454290848
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/generic-bin.nix b/pkgs/development/compilers/julia/generic-bin.nix
> @@ -34,6 +31,16 @@ let
> [...]
> +    # Test flaky because of our RPATH patching
> +    # https://github.com/NixOS/nixpkgs/pull/230965#issuecomment-1545336489
> +    "Compiler/codegen"
> +    "precompile"
> +    "compileall"
> +  ]
> +  ++ lib.optionals (lib.versionOlder version "1.12") [
> +    "compiler/codegen" # older versions test was in lowercase

Nit: I'd suggest changing to

```
# Older versions' test was in lowercase
```

Or maybe modify this to keep the note about RPATH matching for clarity.
