From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Mon, 08 Jun 2026 13:35:40 +0000
Message-ID: <525997.rc3373602703@nixpkgs.nixlore.dev>
In-Reply-To: <525997.rc3373014064@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.rc3373014064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3373602703
X-GitHub-Login: douzebis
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

The goal is explicitly to retrieve protoc's built-in proto, not one from some include path. I made this explicit.
