From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Mon, 08 Jun 2026 21:43:29 +0000
Message-ID: <525997.rc3376534297@nixpkgs.nixlore.dev>
In-Reply-To: <525997.rc3376481333@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.rc3376481333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3376534297
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prototools/fixtures.nix b/pkgs/by-name/pr/prototools/fixtures.nix
> @@ -0,0 +1,26 @@
> [...]
> +runCommand "prototools-fixtures" { nativeBuildInputs = [ protobuf ]; } ''
> +  mkdir -p $out
> +  # -I/dev/null clears any user include path so protoc falls back to its
> +  # built-in well-known types only — exactly what we want here.
> +  protoc \
> +    --descriptor_set_out=$out/descriptor.pb \
> +    -I/dev/null \
> +    google/protobuf/descriptor.proto

Fixed. Replaced -I/dev/null with --proto_path=${protobuf}/include, which explicitly restricts the search path to protobuf's own well-known types directory. This is the idiomatic approach — no awkward /dev/null hack, no temp directory workaround.
