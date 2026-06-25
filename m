From: "joaosreis" <joaosreis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] busybox: fix tests
Date: Thu, 25 Jun 2026 15:11:07 +0000
Message-ID: <534656.rc3475478052@nixpkgs.nixlore.dev>
In-Reply-To: <534656.rc3473671960@nixpkgs.nixlore.dev>
References: <534656@nixpkgs.nixlore.dev> <534656.rc3473671960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534656#discussion_r3475478052
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/busybox/default.nix b/pkgs/os-specific/linux/busybox/default.nix
> @@ -221,60 +228,48 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +        mv cpio.tests cpio.tests.orig
> +        cat > cpio.tests <<'EOF'
> +        #!/bin/sh
> +        fakeroot cpio.tests.orig -- "$@"
> +        EOF
> +        chmod +x cpio.tests
> +
> +        # Use $bindir/busybox directly and 'which sh' instead of 'which ls' since /bin/sh exists in the sandbox but /bin/ls does not

Then I guess there isn't a reproducible way to make this test work. Better to skip it.
