From: "samueldr-at-cyberus" <samueldr-at-cyberus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: add tests
Date: Mon, 08 Jun 2026 19:40:01 +0000
Message-ID: <467609.rc3375886329@nixpkgs.nixlore.dev>
In-Reply-To: <467609.rc3174157768@nixpkgs.nixlore.dev>
References: <467609@nixpkgs.nixlore.dev> <467609.rc3174157768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467609#discussion_r3375886329
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/busybox/default.nix b/pkgs/os-specific/linux/busybox/default.nix
> @@ -183,9 +192,77 @@ stdenv.mkDerivation rec {
> [...]
> +        export SKIP_KNOWN_BUGS=y
>  
> -  passthru.shellPath = "/bin/ash";
> +        # There are some semi-expected locale-related issues, disable tests that rely on it
> +        export CONFIG_UNICODE_USING_LOCALE=y
> +
> +        # DISABLE SOME TESTS
> +        # TODO(balsoft): fix the tests instead of skipping

Just checking in, no issue was made or cross-referenced this :)

No worries if you have got it stashed somewhere else otherwise.
