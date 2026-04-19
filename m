From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surrealdb-surrealkv: init at 2.6.1
Date: Sun, 19 Apr 2026 06:20:22 +0000
Message-ID: <510806.rc3106379414@nixpkgs.nixlore.dev>
In-Reply-To: <510806.rc3105727486@nixpkgs.nixlore.dev>
References: <510806@nixpkgs.nixlore.dev> <510806.rc3105727486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510806#discussion_r3106379414
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surrealdb-surrealkv/package.nix b/pkgs/by-name/su/surrealdb-surrealkv/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +    "storage-surrealkv"
> +  ];
> +
> +  env = {
> +    PROTOC = "${protobuf}/bin/protoc";
> +    PROTOC_INCLUDE = "${protobuf}/include";
> +
> +    RUSTFLAGS = "--cfg surrealdb_unstable";

I dug into this before changing it: the old `--cfg surrealdb_unstable` workaround appears to date back to older SurrealDB releases, but `2.6.1` no longer contains that gate. Rather than add a stale comment, I dropped `RUSTFLAGS` from `surrealdb-surrealkv` in the follow-up commit.
