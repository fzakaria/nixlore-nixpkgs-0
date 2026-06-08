From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Mon, 08 Jun 2026 20:47:26 +0000
Message-ID: <525997.rc3376259568@nixpkgs.nixlore.dev>
In-Reply-To: <525997.rc3373904138@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.rc3373904138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3376259568
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prototext-codec/default.nix b/pkgs/development/python-modules/prototext-codec/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +    protoc \
> +      --descriptor_set_out=prototext/fixtures/prebuilt/knife.pb \
> +      --proto_path=prototext/fixtures/schemas \
> +      knife.proto
> +    protoc \
> +      --descriptor_set_out=prototext/fixtures/prebuilt/enum_collision.pb \
> +      --proto_path=prototext/fixtures/schemas \
> +      enum_collision.proto

Done. Introduced a fixtures derivation (a runCommand that runs the three protoc invocations once and outputs the .pb files to the Nix store) inside prototools/package.nix. Both the Rust (prototext) and Python (prototext-codec) builds now copy the pre-built fixtures from the store path instead of re-running protoc. The derivation is exposed as pkgs.prototools.fixtures via passthru, and prototext-codec receives it as the prototoolsFixtures argument wired in python-packages.nix.
