From: "byteflavour" <byteflavour@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] zitadel: 2.71.7 -> 4.20.3, zitadel-login: init at 4.20.3, protoc-gen-js: 3.21.4 -> 4.0.2
Date: Thu, 10 Sep 2026 14:22:03 +0000
Message-ID: <561044.rc3980075740@nixpkgs.nixlore.dev>
In-Reply-To: <561044.rc3979738548@nixpkgs.nixlore.dev>
References: <561044@nixpkgs.nixlore.dev> <561044.rc3979738548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561044#discussion_r3980075740
X-GitHub-Login: byteflavour
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/zitadel/console.nix b/pkgs/by-name/zi/zitadel/console.nix
> @@ -1,23 +1,25 @@
> [...]
>    protoc-gen-grpc-web,
>    protoc-gen-js,
>  }:
>  
>  let
> -  protobufGenerated = generateProtobufCode {
> +  # console: `buf generate ../proto --include-imports --include-wkt`
> +  # (console/project.json: generate)

It was pointing at the upstream Nx target this derivation stands in for: `generate` in `console/project.json`, which runs that `buf generate` command from `console/`. It didn't say so, and since the generators now run against the pre-built descriptor set instead of `../proto`, it wasn't accurate any more either. Rewritten to spell that out, and the other comments of the same kind with it.
