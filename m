From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mysql-shell: fix build on darwin
Date: Sun, 19 Oct 2025 22:14:42 +0000
Message-ID: <452143.rc2443518675@nixpkgs.nixlore.dev>
In-Reply-To: <452143.patch.cb95077c89f7@nixpkgs.nixlore.dev>
References: <452143@nixpkgs.nixlore.dev> <452143.patch.cb95077c89f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452143#discussion_r2443518675
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -523,6 +523,7 @@ with pkgs;
>          protobuf = protobuf_25.override {
>            abseil-cpp = abseil-cpp_202407;
>          };
> +        stdenv = if stdenv.hostPlatform.isDarwin then llvmPackages_19.stdenv else stdenv;

```suggestion
        stdenv = if stdenv.cc.isClang then llvmPackages_19.stdenv else stdenv;
```

Sounds that the same failure would also occur when building with LLVM on Linux.
