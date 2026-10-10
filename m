From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roc: alpha4 -> nightly-2026-11-09-9e85de7
Date: Sat, 10 Oct 2026 20:52:24 +0000
Message-ID: <564994.rc4239166617@nixpkgs.nixlore.dev>
In-Reply-To: <564994.patch.16023b7c0ee1@nixpkgs.nixlore.dev>
References: <564994@nixpkgs.nixlore.dev> <564994.patch.16023b7c0ee1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564994#discussion_r4239166617
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roc/package.nix b/pkgs/by-name/ro/roc/package.nix
> @@ -1,111 +1,183 @@
> [...]
> -      runHook postCheck
> +    # This also re-signs the binary, which editing it above invalidated; the
> +    # install check below runs it, so a signature left broken fails the build.
> +    + ''
> +      remove-references-to -t ${zig_0_16} $out/bin/roc
>      '';
>  
> +  # The invariant postFixup exists to keep: no zig path back in the closure.

```suggestion
```
[nit] i think this is fairly implicit, so this comment is unnecessary
