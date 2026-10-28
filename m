From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bintools-wrapper: speed up the rpath search and resolve library directories as the kernel does
Date: Wed, 28 Oct 2026 19:55:04 +0000
Message-ID: <579802.rc4405409271@nixpkgs.nixlore.dev>
In-Reply-To: <579802.patch.88c2064d4b7f@nixpkgs.nixlore.dev>
References: <579802@nixpkgs.nixlore.dev> <579802.patch.88c2064d4b7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579802#discussion_r4405409271
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/cc-wrapper/default.nix b/pkgs/test/cc-wrapper/default.nix
> @@ -143,6 +163,60 @@ stdenv.mkDerivation {
> [...]
> +
> +      echo "checking whether ld-wrapper resolves relative -L directories from the working directory... " >&2
> +      # gcc joins -L with a relative directory, which ld-wrapper ignores, so
> +      # pass them to ld separately, as a direct call to ld might.
> +      checkRelative() {
> +        (cd "$1" && ${CC} -Wl,-L,"$2" -lfoo -o "$NIX_BUILD_TOP/relative-rpath-check" ${./ldflags-main.c})
> +        ${READELF} -d relative-rpath-check | grep -F "${fooLib}/lib"
> +      }

Run the binary under `${emulator}` here?
