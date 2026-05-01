From: "samueldr-at-cyberus" <samueldr-at-cyberus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: add tests
Date: Fri, 01 May 2026 16:47:03 +0000
Message-ID: <467609.rc3174157768@nixpkgs.nixlore.dev>
In-Reply-To: <467609.patch.5f1357f5a93b@nixpkgs.nixlore.dev>
References: <467609@nixpkgs.nixlore.dev> <467609.patch.5f1357f5a93b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467609#discussion_r3174157768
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

`TODO` when? It this going to be tracked once this PR is merged?

(Sorry, stock review comment when I see a `TODO` or similar comments :))
