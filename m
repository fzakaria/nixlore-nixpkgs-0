From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Mon, 08 Jun 2026 14:17:41 +0000
Message-ID: <525997.rc3373904138@nixpkgs.nixlore.dev>
In-Reply-To: <525997.patch.d5a18920720a@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.patch.d5a18920720a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3373904138
X-GitHub-Login: copilot-pull-request-reviewer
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

The protobuf fixture generation via `protoc` is duplicated elsewhere in this PR (also done for the Rust `prototext` build). Consider deduplicating this logic (e.g., a shared Nix helper snippet/function, or a single derivation that generates and exposes the fixtures to both builds). This reduces the chance of the two copies drifting and simplifies future updates.
