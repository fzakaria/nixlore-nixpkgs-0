From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] command-not-found: init package
Date: Wed, 11 Nov 2026 23:53:02 +0000
Message-ID: <574536.rc4544537823@nixpkgs.nixlore.dev>
In-Reply-To: <574536.patch.0d86b7ea3a31@nixpkgs.nixlore.dev>
References: <574536@nixpkgs.nixlore.dev> <574536.patch.0d86b7ea3a31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574536#discussion_r4544537823
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/command-not-found/package.nix b/pkgs/by-name/co/command-not-found/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  # If dbPath doesn't exist, we must not include it in the replacements.
> +  # Otherwise, it will be forced and nix will throw an evaluation error.
> +  // lib.optionalAttrs (builtins.pathExists dbPath) {
> +    inherit dbPath;
> +  };
> +
> +  passthru = {
> +    inherit dbPath;


```suggestion
    inherit dbPath;
    tests = {
      inherit (nixosTests) command-not-found;
    };
```

Of course also eventually add this. This is the reason we're moving command-not-found to a separate package in the first place.
