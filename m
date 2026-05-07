From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sjmcl: init at 1.0.0
Date: Thu, 07 May 2026 06:53:31 +0000
Message-ID: <517564.rc3199449316@nixpkgs.nixlore.dev>
In-Reply-To: <517564.patch.07f2e7cc4afc@nixpkgs.nixlore.dev>
References: <517564@nixpkgs.nixlore.dev> <517564.patch.07f2e7cc4afc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517564#discussion_r3199449316
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sj/sjmcl-unwrapped/package.nix b/pkgs/by-name/sj/sjmcl-unwrapped/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    webkitgtk_4_1
> +  ];
> +
> +  cargoRoot = "src-tauri";
> +  buildAndTestSubdir = finalAttrs.cargoRoot;
> +
> +  defaultTauriBundleType = "deb";
> +

`defaultTauriBundleType = "deb"` forces the Linux bundle type even when building on Darwin. Since `cargo-tauri.hook` already selects the right bundle type per platform (deb on Linux, app on Darwin), this override can break Darwin builds and is redundant on Linux. Consider removing it or making it platform-conditional.
