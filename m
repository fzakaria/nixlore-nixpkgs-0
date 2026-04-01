From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atmos: 1.194.1 -> 1.212.0
Date: Wed, 01 Apr 2026 17:18:01 +0000
Message-ID: <503719.rc3023492251@nixpkgs.nixlore.dev>
In-Reply-To: <503719.patch.0f0f4fa42cfd@nixpkgs.nixlore.dev>
References: <503719@nixpkgs.nixlore.dev> <503719.patch.0f0f4fa42cfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503719#discussion_r3023492251
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atmos/package.nix b/pkgs/by-name/at/atmos/package.nix
> @@ -3,20 +3,21 @@
> [...]
>      repo = "atmos";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-vQVkuvmqVbwvpcfzgNfI0aGKhEIaQC2626nBppoNsuM=";
> +    hash = "sha256-WrZ8DkuCTmhkgDfFGZg/jDOY8LasufFI6tkDbRFHkP0=";
>    };
>  
> -  vendorHash = "sha256-5ScxdWUoxs4unQ0IdTpQ0s6Dr0uOmdaRmYRWknVUGOU=";
> +  vendorHash = "sha256-WHGXjxYWIbcddqtABtImxoXXbWGGt74ngqhFh4RaNlU=";

```suggestion
  subPackages = [ "." ];
```

This fixes & speeds up the build significantly. We only need the atmos binary, anyway.
Tested working w/ this change on both aarch64-darwin & x86-64-linux.
