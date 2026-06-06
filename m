From: "MaxCan-Code" <MaxCan-Code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ngn-k: drop patches, add passthru.tests
Date: Sat, 06 Jun 2026 22:27:44 +0000
Message-ID: <528907.rc3368373833@nixpkgs.nixlore.dev>
In-Reply-To: <528907.rc3368338473@nixpkgs.nixlore.dev>
References: <528907@nixpkgs.nixlore.dev> <528907.rc3368338473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528907#discussion_r3368373833
X-GitHub-Login: MaxCan-Code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ng/ngn-k/package.nix b/pkgs/by-name/ng/ngn-k/package.nix
> @@ -46,11 +44,13 @@ stdenv.mkDerivation {
> [...]
> -    install -Dm755 repl.k "$out/bin/k-repl"
> +    install -Dm755 repl.k "$out/bin/repl.k"
>      install -Dm755 libk.so "$lib/lib/libk.so"
>      install -Dm644 k.h "$dev/include/k.h"
>      install -Dm644 LICENSE -t "$out/share/ngn-k"
> -    substituteInPlace "$out/bin/k-repl" --replace-fail "#!k" "#!$out/bin/k"
> +    substituteInPlace "$out/bin/repl.k" --replace-fail "#!k" "#!$out/bin/k"
> +    ln -s ../share/ngn-k/LICENSE "$out/bin/LICENSE"

Patches are fragile when overriding the src. This k implementation is no longer supported and build fails when overriding with growler/k.
