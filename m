From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apple-sdk_27: init at 27.0
Date: Thu, 17 Sep 2026 07:53:37 +0000
Message-ID: <564039.rc4034441972@nixpkgs.nixlore.dev>
In-Reply-To: <564039.rc4031350015@nixpkgs.nixlore.dev>
References: <564039@nixpkgs.nixlore.dev> <564039.rc4031350015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564039#discussion_r4034441972
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6775,9 +6775,9 @@ with pkgs;
>  
>    ### DEVELOPMENT / LIBRARIES / DARWIN SDKS
>  
> -  apple-sdk_14 = callPackage ../by-name/ap/apple-sdk/package.nix { darwinSdkMajorVersion = "14"; };
> -  apple-sdk_15 = callPackage ../by-name/ap/apple-sdk/package.nix { darwinSdkMajorVersion = "15"; };
> -  apple-sdk_26 = callPackage ../by-name/ap/apple-sdk/package.nix { darwinSdkMajorVersion = "26"; };
> +  apple-sdk_14 = apple-sdk.override { darwinSdkMajorVersion = "14"; };

I have successfully built `stdenv, llvmPackages_*.llvm, apple-sdk_*, apple-sdk.tests.apple-sdk_*`, so I'm confident in saying that the change to how the sdks are defined doesn't affect anything major. I'm happy to keep these changes in, all I have left to verify is what happens on older macOS versions.
