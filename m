From: "dmfrpro" <dmfrpro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bear: 4.0.4 -> 4.2.3
Date: Fri, 09 Oct 2026 23:18:02 +0000
Message-ID: <572279.rc4235332322@nixpkgs.nixlore.dev>
In-Reply-To: <572279.rc4235227947@nixpkgs.nixlore.dev>
References: <572279@nixpkgs.nixlore.dev> <572279.rc4235227947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572279#discussion_r4235332322
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bear/package.nix b/pkgs/by-name/be/bear/package.nix
> @@ -1,41 +1,79 @@
> [...]
> -      --replace-fail 'const DEFAULT_WRAPPER_PATH: &str = "/usr/local/libexec/bear";' \
> -        "const DEFAULT_WRAPPER_PATH: &str = \"$out/libexec/bear\";" \
> -      --replace-fail 'const DEFAULT_PRELOAD_PATH: &str = "/usr/local/libexec/bear/$LIB";' \
> -        "const DEFAULT_PRELOAD_PATH: &str = \"$out/lib\";"
> -  '';
> +  # buildRustPackage sets RUST_LOG="", which bear's env_logger parses
> +  # as error-only, hiding warnings the tests assert on.
> +  env.RUST_LOG = "info";

nope, it's build-time-only envvar (ofc for passing tests)
At least I run 4.2.2 bear downstream recipe on my job and doesn't encounter extra logs
