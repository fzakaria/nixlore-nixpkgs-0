From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocmPackages.hiprt: tidy, disable kernel encryption support
Date: Mon, 29 Sep 2025 12:42:48 +0000
Message-ID: <443608.rc2387804555@nixpkgs.nixlore.dev>
In-Reply-To: <443608.patch.882158afe0f6@nixpkgs.nixlore.dev>
References: <443608@nixpkgs.nixlore.dev> <443608.patch.882158afe0f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443608#discussion_r2387804555
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/hiprt/default.nix b/pkgs/development/rocm-modules/6/hiprt/default.nix
> @@ -20,13 +19,11 @@ stdenv.mkDerivation (finalAttrs: {
>    };
>  
>    postPatch = ''
> -    g++ contrib/easy-encryption/cl.cpp -o contrib/easy-encryption/bin/linux/ee64 #replacing prebuilt binary

Probably should `rm` the pre-built binary to ensure it is not used.
