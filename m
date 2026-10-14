From: "Anton-4" <Anton-4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roc: alpha4 -> nightly-2026-11-09-9e85de7
Date: Wed, 14 Oct 2026 17:02:04 +0000
Message-ID: <564994.rc4273824892@nixpkgs.nixlore.dev>
In-Reply-To: <564994.rc4239406752@nixpkgs.nixlore.dev>
References: <564994@nixpkgs.nixlore.dev> <564994.rc4239406752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564994#discussion_r4273824892
X-GitHub-Login: Anton-4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roc/package.nix b/pkgs/by-name/ro/roc/package.nix
> @@ -1,111 +1,183 @@
> [...]
> +  installCheckPhase = ''
> +    runHook preInstallCheck
> +
> +    # The sysroot path baked in at build time points into this source tree, and
> +    # a build tree that still has it would hide a missing install. Move it away
> +    # so the Mach-O links below can only use the copy installed next to the
> +    # binary.
> +    ${lib.optionalString stdenv.hostPlatform.isDarwin ''mv src/cli/darwin "$TMPDIR/build-tree-darwin"''}

Sounds good, I'll do it like that :)
