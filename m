From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microkit-sdk: init at 2.3.1
Date: Fri, 09 Oct 2026 15:32:02 +0000
Message-ID: <572133.rc4231800408@nixpkgs.nixlore.dev>
In-Reply-To: <572133.patch.acfa8d94bc2a@nixpkgs.nixlore.dev>
References: <572133@nixpkgs.nixlore.dev> <572133.patch.acfa8d94bc2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572133#discussion_r4231800408
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microkit-sdk/package.nix b/pkgs/by-name/mi/microkit-sdk/package.nix
> @@ -0,0 +1,234 @@
> [...]
> +        hash = "sha256-tA/jFH0O/lroAjhihp58nNfsWTClJxTnkxJydKl9jDA=";
> +      })
> +    ];
> +    # Include the dependencies needed by -Z build-std for the initialiser.
> +    postBuild = ''
> +      cp -rsn ${rustPlatform.rustVendorSrc}/* "$out/source-registry-0/"
> +    '';
> +  };

What is going on here. symlinkjoin with only one package is a bit useless.
