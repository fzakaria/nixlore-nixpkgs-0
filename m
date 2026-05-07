From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] z13ctl: init at 1.1.6
Date: Thu, 07 May 2026 06:24:24 +0000
Message-ID: <517531.rc3199297555@nixpkgs.nixlore.dev>
In-Reply-To: <517531.rc3199270567@nixpkgs.nixlore.dev>
References: <517531@nixpkgs.nixlore.dev> <517531.rc3199270567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517531#discussion_r3199297555
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/z1/z13ctl/package.nix b/pkgs/by-name/z1/z13ctl/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    rev = "v1.1.6";
> +    hash = "sha256-21mdAzbw8JISDLG7iSEI4VCephDTtbioN0/RRxvCLR8=";
> +  };
> +
> +  vendorHash = "sha256-ftkcianIR36PNAoMOVuk4lUr7goWUcHhjyNseUraJU0=";
> +
> +  subPackages = [ "." ];
> +

And I don't know if it the case here but sometimes, you must add a flag to the compiler to set the version see this example: 
```
    "-X main.version=${finalAttrs.version}"
```
In https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/sb/sbb-tui/package.nix
