From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dxmt: init at 0.80
Date: Mon, 11 May 2026 23:42:47 +0000
Message-ID: <519111.rc3222810066@nixpkgs.nixlore.dev>
In-Reply-To: <519111.rc3222790743@nixpkgs.nixlore.dev>
References: <519111@nixpkgs.nixlore.dev> <519111.rc3222790743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519111#discussion_r3222810066
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dx/dxmt/package.nix b/pkgs/by-name/dx/dxmt/package.nix
> @@ -0,0 +1,123 @@
> [...]
> +    ];
> +
> +    cmakeFlags = [
> +      "-DLLVM_ENABLE_ZSTD=OFF"
> +      "-DLLVM_BUILD_TOOLS=Off"
> +      "-S ../llvm"
> +    ];
> +  };

Yeah, I tried that at first and ran into issues, I tried resurrecting a minimal set of changes for LLVM 15 from nixpkgs (which has since been removed) but that seemed highly nontrivial. Is there any value in passing this as an input to let end users override it?
