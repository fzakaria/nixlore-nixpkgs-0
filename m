From: "aqrln" <aqrln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] prisma, prisma-engines: 6.19.0 -> 7.0.1
Date: Fri, 19 Dec 2025 14:59:48 +0000
Message-ID: <472380.rc2635366507@nixpkgs.nixlore.dev>
In-Reply-To: <472380.patch.688c34105ce3@nixpkgs.nixlore.dev>
References: <472380@nixpkgs.nixlore.dev> <472380.patch.688c34105ce3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472380#discussion_r2635366507
X-GitHub-Login: aqrln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prisma-engines_7/package.nix b/pkgs/by-name/pr/prisma-engines_7/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +  preBuild = ''
> +    export OPENSSL_DIR=${lib.getDev openssl}
> +    export OPENSSL_LIB_DIR=${lib.getLib openssl}/lib
> +
> +    export PROTOC=${protobuf}/bin/protoc
> +    export PROTOC_INCLUDE="${protobuf}/include";
> +

These are not used (since 6.1.0 or so iirc, so you should be able to delete these two in both packages)
