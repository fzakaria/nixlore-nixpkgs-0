From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: restrict default pie patch to known good GOARCH
Date: Thu, 09 Oct 2025 15:23:40 +0000
Message-ID: <449995.rc2417121350@nixpkgs.nixlore.dev>
In-Reply-To: <449995.rc2416766678@nixpkgs.nixlore.dev>
References: <449995@nixpkgs.nixlore.dev> <449995.rc2416766678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449995#discussion_r2417121350
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.24.nix b/pkgs/development/compilers/go/1.24.nix
> @@ -24,6 +24,26 @@ let
> [...]
> +    "riscv64"
> +  ];
> +  supportsDefaultPie =
> +    lib.all (platform: builtins.elem platform.go.GOARCH supportedDefaultPieGoArch)
> +      [
> +        stdenv.hostPlatform
> +        stdenv.targetPlatform
> +      ];

I kinda like that if not for `"amd64" = false;` still turning it on
