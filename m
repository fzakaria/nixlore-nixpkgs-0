From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.apache-tvm-ffi: build torch-c-dlpack-ext C extension
Date: Tue, 31 Mar 2026 22:06:21 +0000
Message-ID: <504334.rc3018670882@nixpkgs.nixlore.dev>
In-Reply-To: <504334.rc3012462455@nixpkgs.nixlore.dev>
References: <504334@nixpkgs.nixlore.dev> <504334.rc3012462455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504334#discussion_r3018670882
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apache-tvm-ffi/default.nix b/pkgs/development/python-modules/apache-tvm-ffi/default.nix
> @@ -59,6 +64,19 @@ buildPythonPackage (finalAttrs: {
>      writableTmpDirAsHomeHook
>    ];
>  
> +  nativeBuildInputs = [
> +    build
> +  ];
> +
> +  # The torch_c_dlpack_ext extension requires tvm-ffi to be installed

Well, dunno, it's kinda just a specific add-on, in-tree, and it doesn't cost much to just build it - breaking it out just causes even more of the "random python DS ecosysten" clutter to me. Would there be separate maintainers etc?
