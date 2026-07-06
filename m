From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cling: move env variable into env for structuredAttrs
Date: Mon, 06 Jul 2026 15:14:40 +0000
Message-ID: <524042.rc3529984312@nixpkgs.nixlore.dev>
In-Reply-To: <524042.patch.ca54e4ed154c@nixpkgs.nixlore.dev>
References: <524042@nixpkgs.nixlore.dev> <524042.patch.ca54e4ed154c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524042#discussion_r3529984312
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cling/package.nix b/pkgs/by-name/cl/cling/package.nix
> @@ -99,7 +99,7 @@ let
>        "-DLLVM_ENABLE_LIBCXXABI=ON"
>      ];
>  
> -    CPPFLAGS = if useLLVMLibcxx then [ "-stdlib=libc++" ] else [ ];
> +    env.CPPFLAGS = if useLLVMLibcxx then [ "-stdlib=libc++" ] else [ ];

error: The `env` attribute set can only contain derivation, string, boolean or integer attributes. The `CPPFLAGS` attribute is of type list.
