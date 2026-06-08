From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Mon, 08 Jun 2026 13:54:26 +0000
Message-ID: <525997.rc3373733810@nixpkgs.nixlore.dev>
In-Reply-To: <525997.patch.d5a18920720a@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.patch.d5a18920720a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3373733810
X-GitHub-Login: copilot-pull-request-reviewer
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

The Cargo package selected for the build (`-p prototext_codec`) doesn’t obviously match the library file being installed (`libprototext_codec_lib.*`). If the produced artifact name differs, the `cp` will fail at install time. Consider aligning the `cargo build -p ...` target with the crate that actually produces `libprototext_codec_lib` (or adjust the installed filename/path to the artifact Cargo produces), so the build and install phases are consistent.
