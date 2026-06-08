From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Mon, 08 Jun 2026 12:02:27 +0000
Message-ID: <525997.rc3373014064@nixpkgs.nixlore.dev>
In-Reply-To: <525997.patch.d5a18920720a@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.patch.d5a18920720a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3373014064
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prototools/package.nix b/pkgs/by-name/pr/prototools/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +
> +    patchPhase = ''
> +      runHook prePatch
> +      mkdir -p prototext/fixtures/prebuilt
> +      # google/protobuf/descriptor.proto is part of protobuf's include tree.
> +      protoc \
> +        --descriptor_set_out=prototext/fixtures/prebuilt/descriptor.pb \
> +        google/protobuf/descriptor.proto

`google/protobuf/descriptor.proto` is part of protobuf’s include tree, but this `protoc` invocation doesn’t add `${protobuf}/include` to the include path. This will typically fail because `protoc` won’t find the file. Add an explicit include path (e.g., `-I${protobuf}/include` and/or `--proto_path=${protobuf}/include`) to make the build deterministic.
