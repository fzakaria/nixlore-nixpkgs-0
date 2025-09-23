From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_intelli-shell:_0.2.7_=E2=86=92_3.1.0?=
Date: Tue, 23 Sep 2025 11:49:14 +0000
Message-ID: <445490.rc2372045648@nixpkgs.nixlore.dev>
In-Reply-To: <445490.patch.6cd8b9babc59@nixpkgs.nixlore.dev>
References: <445490@nixpkgs.nixlore.dev> <445490.patch.6cd8b9babc59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445490#discussion_r2372045648
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intelli-shell/package.nix b/pkgs/by-name/in/intelli-shell/package.nix
> @@ -11,21 +11,46 @@
> [...]
>    ];
>  
> +  patchPhase = ''
> +    echo "Adding missing Debug + PartialEq derives for intelli-shell"
> +
> +    # Add Debug + PartialEq for structs and enums in Rust source files
> +    for file in src/config.rs src/model/template.rs src/model/variable.rs src/model/command.rs src/model/completion.rs; do
> +      # For each struct that doesn't already have a derive, insert Debug + PartialEq

Could you write a bit about the reasoning behind this? Does the code not build as is? Should we notify upstream?
