From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dirsearch: 0.4.3 -> 0.5.0, add top level alias (with toPythonApplication)
Date: Tue, 01 Sep 2026 22:01:34 +0000
Message-ID: <552696.rc3908819713@nixpkgs.nixlore.dev>
In-Reply-To: <552696.patch.53f141f0c029@nixpkgs.nixlore.dev>
References: <552696@nixpkgs.nixlore.dev> <552696.patch.53f141f0c029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552696#discussion_r3908819713
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dirsearch/default.nix b/pkgs/development/python-modules/dirsearch/default.nix
> @@ -1,122 +1,127 @@
> [...]
> +    "httpx"
> +    "httpx-ntlm"
>    ];
>  
> +  passthru = {
> +    dirsearch-native = callPackage ./dirsearch-native.nix {
> +      inherit (finalAttrs) src meta;
> +    };

Since you have flags to enable/disable features, you may want to have some `passthru.tests` here to confirm flags don't break the build.
