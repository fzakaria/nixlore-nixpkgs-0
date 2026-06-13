From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] various: migrate to by-name
Date: Sat, 13 Jun 2026 12:07:33 +0000
Message-ID: <529333.rc3407931294@nixpkgs.nixlore.dev>
In-Reply-To: <529333.patch.8e530800899d@nixpkgs.nixlore.dev>
References: <529333@nixpkgs.nixlore.dev> <529333.patch.8e530800899d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529333#discussion_r3407931294
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shogun/package.nix b/pkgs/by-name/sh/shogun/package.nix
> @@ -15,7 +15,7 @@
>    lapack,
>    glpk,
>    # data
> -  protobuf,
> +  protobuf_21,

For overridability, this should probably have something like `passthru.protobuf = protobuf_21;` set and then you could reference `finalAttrs.passthru.protobuf` in the derivation. If someone wanted to use some other protobuf version, they'd have to override `protobuf_21 = protobuf_22;` for instance, and when the package updates to a different version, they have to keep up with the name of the `protobuf_xyz` arg
