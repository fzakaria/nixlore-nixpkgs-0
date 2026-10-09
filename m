From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bear: 4.0.4 -> 4.2.3
Date: Fri, 09 Oct 2026 22:55:40 +0000
Message-ID: <572279.rc4235227947@nixpkgs.nixlore.dev>
In-Reply-To: <572279.patch.5dd1b3db41a8@nixpkgs.nixlore.dev>
References: <572279@nixpkgs.nixlore.dev> <572279.patch.5dd1b3db41a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572279#discussion_r4235227947
X-GitHub-Login: DieracDelta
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

hmm so setting RUST_LOG="info" is required to pass the rust tests? does this mean info logging is going to happen when I run the binary?
