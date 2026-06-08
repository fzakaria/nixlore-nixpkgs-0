From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Mon, 08 Jun 2026 12:02:28 +0000
Message-ID: <525997.rc3373014262@nixpkgs.nixlore.dev>
In-Reply-To: <525997.patch.d5a18920720a@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.patch.d5a18920720a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3373014262
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prototext-codec/default.nix b/pkgs/development/python-modules/prototext-codec/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +  # three pre-compiled .pb fixture files.
> +  patchPhase = ''
> +    runHook prePatch
> +    mkdir -p prototext/fixtures/prebuilt
> +    protoc \
> +      --descriptor_set_out=prototext/fixtures/prebuilt/descriptor.pb \
> +      -I${pkgs.protobuf}/include \
> +      google/protobuf/descriptor.proto

This derivation takes both `pkgs` and `protobuf` as arguments but uses `pkgs.protobuf` directly. This makes the dependency wiring less clear and can complicate overrides. Prefer consistently using the `protobuf` argument for `nativeBuildInputs` and for the include path (and drop the `pkgs` dependency here if it’s only used for protobuf).
