From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Mon, 08 Jun 2026 14:11:45 +0000
Message-ID: <525997.rc3373859241@nixpkgs.nixlore.dev>
In-Reply-To: <525997.rc3373733810@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.rc3373733810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3373859241
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prototext-codec/default.nix b/pkgs/development/python-modules/prototext-codec/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +      knife.proto
> +    protoc \
> +      --descriptor_set_out=prototext/fixtures/prebuilt/enum_collision.pb \
> +      --proto_path=prototext/fixtures/schemas \
> +      enum_collision.proto
> +    cargo build --release --lib -p prototext_codec \
> +      --offline \
> +      --frozen

The [lib] section in prototext-pyo3/Cargo.toml sets name = "prototext_codec_lib" independently of the package name prototext_codec. Cargo produces libprototext_codec_lib.so as expected, and the cp path is correct. This is confirmed by the successful build.
