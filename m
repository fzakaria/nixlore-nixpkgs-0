From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus: fix cross-build
Date: Sun, 07 Dec 2025 18:24:01 +0000
Message-ID: <467142.rc2596500773@nixpkgs.nixlore.dev>
In-Reply-To: <467142.patch.4efbf5545968@nixpkgs.nixlore.dev>
References: <467142@nixpkgs.nixlore.dev> <467142.patch.4efbf5545968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467142#discussion_r2596500773
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus/package.nix b/pkgs/by-name/pr/prometheus/package.nix
> @@ -55,48 +56,71 @@ buildGoModule (finalAttrs: {
>      hash = "sha256-oOEvNZFlYtTNBsn+B2pAWXi0A2oJ6IAo7V8bOLtjfCM=";
>    };
>  
> +  buildHostGenerated = buildPackages.buildGoModule {

```suggestion
  # Go started using the compiler even with `CGO_ENABLED=0`. Therefore to fix cross-compilation, either this separate
  # `buildGoModule` approach must be used, or the approach taken in 756865d780f3c4403cb9dc59a08303561bfc26e7.
  # `aarch64-unknown-linux-gnu-gcc: error: unrecognized command-line option '-m64'`
  buildHostGenerated = buildPackages.buildGoModule {
```

https://github.com/NixOS/nixpkgs/pull/465092/commits/756865d780f3c4403cb9dc59a08303561bfc26e7
