From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: fix tests on musl
Date: Tue, 06 Oct 2026 16:30:54 +0000
Message-ID: <570907.rc4197901233@nixpkgs.nixlore.dev>
In-Reply-To: <570907.rc4197888328@nixpkgs.nixlore.dev>
References: <570907@nixpkgs.nixlore.dev> <570907.rc4197888328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570907#discussion_r4197901233
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
> @@ -105,6 +105,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  # intentional use-after-free cases in the original. They segfault with
> +  # allocators that return freed memory to the OS eagerly, such as musl's.
> +  postPatch = ''
> +    substituteInPlace test/capi3c.test \
> +      --replace-fail \
> +        'if {[clang_sanitize_address]==0} {' \
> +        'if {0 && [clang_sanitize_address]==0} {'
> +  '';

It's just quite hard to upstream stuff to sqlite.
