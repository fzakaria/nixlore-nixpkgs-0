From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linkding: add darwin support
Date: Mon, 12 Oct 2026 00:04:37 +0000
Message-ID: <567455.rc4243799633@nixpkgs.nixlore.dev>
In-Reply-To: <567455.patch.e15a602dcae7@nixpkgs.nixlore.dev>
References: <567455@nixpkgs.nixlore.dev> <567455.patch.e15a602dcae7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567455#discussion_r4243799633
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linkding/package.nix b/pkgs/by-name/li/linkding/package.nix
> @@ -28,6 +28,8 @@ let
>      python3 = python;
>    };
>  
> +  icuExtensionSuffix = if stdenv.hostPlatform.isDarwin then "dylib" else "so";

This could use `stdenv.hostPlatform.extensions.sharedLibrary`, which evaluates to `.dylib` on darwin and `.so` on Linux.
