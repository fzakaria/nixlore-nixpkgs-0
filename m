From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cantus: init at 0.4.0
Date: Sun, 21 Dec 2025 19:59:24 +0000
Message-ID: <472964.rc2638069513@nixpkgs.nixlore.dev>
In-Reply-To: <472964.patch.84664fb9bbc8@nixpkgs.nixlore.dev>
References: <472964@nixpkgs.nixlore.dev> <472964.patch.84664fb9bbc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472964#discussion_r2638069513
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cantus/package.nix b/pkgs/by-name/ca/cantus/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    vulkan-loader
> +  ];
> +
> +  buildInputs = [
> +    stdenv.cc.cc.lib
> +    libxkbcommon
> +  ]
> +  ++ runtimeDependencies;

`runtimeDependencies` is not a standard attr, let's not use it
```suggestion
  buildInputs = [
    stdenv.cc.cc.lib
    libxkbcommon
    wayland
    vulkan-loader
  ];
```
