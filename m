From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] aws-lc: allow building with prefixed symbols
Date: Sun, 01 Nov 2026 10:26:33 +0000
Message-ID: <581545.rc4435243057@nixpkgs.nixlore.dev>
In-Reply-To: <581545.rc4434175060@nixpkgs.nixlore.dev>
References: <581545@nixpkgs.nixlore.dev> <581545.rc4434175060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581545#discussion_r4435243057
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aws-lc/package.nix b/pkgs/by-name/aw/aws-lc/package.nix
> @@ -28,26 +62,43 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  '';
> +
>    cmakeFlags = [
>      (lib.cmakeBool "BUILD_SHARED_LIBS" useSharedLibraries)
> -    (lib.cmakeBool "DISABLE_GO" true)
> -    (lib.cmakeBool "DISABLE_PERL" true)
>      (lib.cmakeBool "GENERATE_RUST_BINDINGS" withRustBindings)
> +    (lib.cmakeBool "ENABLE_DIST_PKG" true)

this seems like a good workaround.
I tested `trusttunnel-endpoint` which now also builds successfully on darwin.

Ideally we should send a proper patch to upstream later.
