From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.gnupg: fix flaky tests with upstream patches
Date: Sun, 15 Mar 2026 13:15:44 +0000
Message-ID: <500047.rc2936727167@nixpkgs.nixlore.dev>
In-Reply-To: <500047.patch.198d6043fa63@nixpkgs.nixlore.dev>
References: <500047@nixpkgs.nixlore.dev> <500047.patch.198d6043fa63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500047#discussion_r2936727167
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/gnupg/default.nix b/pkgs/development/php-packages/gnupg/default.nix
> @@ -41,11 +42,24 @@ buildPecl {
>      substituteInPlace tests/gnupg_oo_init_file_name.phpt \
>        --replace-fail '/usr/bin/gpg' '${gnupg}/bin/gpg' \
>        --replace-fail 'string(12)' 'string(${toString (lib.stringLength "${gnupg}/bin/gpg")})'
> +    # Suppress warnings from unlinking socket files that gpg-agent may have
> +    # already removed during shutdown (TOCTOU race in cleanup code).
> +    substituteInPlace tests/gnupgt.inc \

If this stabilizes CI I'll PR is upstream.
