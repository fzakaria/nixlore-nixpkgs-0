From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.cuda-bindings: fix build
Date: Tue, 20 Oct 2026 12:13:58 +0000
Message-ID: <576123.rc4324788393@nixpkgs.nixlore.dev>
In-Reply-To: <576123.patch.42d6a2ba2321@nixpkgs.nixlore.dev>
References: <576123@nixpkgs.nixlore.dev> <576123.patch.42d6a2ba2321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576123#discussion_r4324788393
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cuda-bindings/13_4.nix b/pkgs/development/python-modules/cuda-bindings/13_4.nix
> @@ -35,6 +43,11 @@
>    ];
>  
>    disabledTests = [
> +    # Cython 3.3 no longer implicitly converts int to CUarray/cudaArray_t, fixed in the tests by

`optionals (versionOlder ...)`
