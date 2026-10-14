From: "dmfrpro" <dmfrpro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bear: 4.0.4 -> 4.2.3
Date: Wed, 14 Oct 2026 08:02:16 +0000
Message-ID: <572279.rc4268233145@nixpkgs.nixlore.dev>
In-Reply-To: <572279.rc4235224033@nixpkgs.nixlore.dev>
References: <572279@nixpkgs.nixlore.dev> <572279.rc4235224033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572279#discussion_r4268233145
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bear/package.nix b/pkgs/by-name/be/bear/package.nix
> @@ -1,41 +1,79 @@
> [...]
> -        "const DEFAULT_PRELOAD_PATH: &str = \"$out/lib\";"
> -  '';
> +  # buildRustPackage sets RUST_LOG="", which bear's env_logger parses
> +  # as error-only, hiding warnings the tests assert on.
> +  env.RUST_LOG = "info";
> +
> +  checkFlags = [
> +    # exec*p PATH search falls back to libc's default path, empty in the sandbox

UPD: fixed in bear 4.2.3, removed here
