From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: add tests
Date: Mon, 04 May 2026 14:09:54 +0000
Message-ID: <467609.rc3182132393@nixpkgs.nixlore.dev>
In-Reply-To: <467609.rc3174157768@nixpkgs.nixlore.dev>
References: <467609@nixpkgs.nixlore.dev> <467609.rc3174157768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467609#discussion_r3182132393
X-GitHub-Login: balsoft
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

Yeah, good call. I'll make an issue about it to track progress. I hope to get back to this within this year :)
