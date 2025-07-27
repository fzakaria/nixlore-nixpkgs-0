From: "noebm" <noebm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.3.3 -> 6.4.3
Date: Sun, 27 Jul 2025 09:56:15 +0000
Message-ID: <427944.rc2233891955@nixpkgs.nixlore.dev>
In-Reply-To: <427944.patch.a9df0e86f645@nixpkgs.nixlore.dev>
References: <427944@nixpkgs.nixlore.dev> <427944.patch.a9df0e86f645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427944#discussion_r2233891955
X-GitHub-Login: noebm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/llvm/default.nix b/pkgs/development/rocm-modules/6/llvm/default.nix
> @@ -443,6 +465,7 @@ rec {
>          relative = "compiler-rt";
>        })
>      ];
> +    hardeningDisable = [ "fortify" ];

Hi,
if this is related to openat in rtsan_interceptors.cpp, https://github.com/llvm/llvm-project/pull/100986/ might be an alternative.
