From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webeep-sync: init at 1.0.3-unstable-2024-04-30
Date: Sun, 29 Mar 2026 19:21:04 +0000
Message-ID: <501366.rc3006653101@nixpkgs.nixlore.dev>
In-Reply-To: <501366.rc3006051915@nixpkgs.nixlore.dev>
References: <501366@nixpkgs.nixlore.dev> <501366.rc3006051915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501366#discussion_r3006653101
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webeep-sync/package.nix b/pkgs/by-name/we/webeep-sync/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +    electron
> +    copyDesktopItems
> +  ];
> +
> +  pnpmDeps = fetchPnpmDeps {
> +    inherit (finalAttrs) pname version src;
> +    hash = "sha256-Yrnh9634K770l9WxKS7CddkWds2fhULd3aGhsOBHBN8=";
> +    fetcherVersion = 1;

> How do i add that argument to makeWrapper only if smaller is true?

With `optionalString`, this is how it behaves:
```console
nix-repl> lib.optionalString true "test"
"test"

nix-repl> lib.optionalString false "test"
""
```

This is how can use it for your example:
```diff
-      --set NODE_OPTIONS "--enable-source-maps" \
+      ${lib.optionalString smaller ''--set NODE_OPTIONS "--enable-source-maps" \''}
```

It's not a bad idea, but I'm not sure if it's worth adding an argument for this. Personally I'd disable source maps, and if a user finds an issue where they need to look at the application's source code, they can modify the nix derivation to enable source maps or do other modifications to debug or provide more information for reporting an issue.
On the other hand there are 3 instances of `--enable-source-maps` in nixpkgs, without any guards. A slightly more popular solution is a `withDebug` flag that is off by default, probably we should go with this.
