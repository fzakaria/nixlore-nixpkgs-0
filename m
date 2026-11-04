From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rocksdb: refactor and update to 11.8.1
Date: Wed, 04 Nov 2026 01:42:24 +0000
Message-ID: <576026.rc4462594867@nixpkgs.nixlore.dev>
In-Reply-To: <576026.patch.a4acb7dac833@nixpkgs.nixlore.dev>
References: <576026@nixpkgs.nixlore.dev> <576026.patch.a4acb7dac833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576026#discussion_r4462594867
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rocksdb/package.nix b/pkgs/by-name/ro/rocksdb/package.nix
> @@ -16,19 +16,24 @@
>    liburing,
>    enableShared ? !stdenv.hostPlatform.isStatic,
>    sse42Support ? stdenv.hostPlatform.sse4_2Support,
> +  version ? "10.10.1",

Keep using the overrideAttrs pattern, we don't need these new parameters, and it is pretty dangerous to have parameters with these generic names, as callPackage may fill them in.
