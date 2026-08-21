From: "supermarin" <supermarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cliamp: build with same ldflags as project makefile
Date: Fri, 21 Aug 2026 16:22:15 +0000
Message-ID: <555123.rc3831886698@nixpkgs.nixlore.dev>
In-Reply-To: <555123.patch.3c20022a66f8@nixpkgs.nixlore.dev>
References: <555123@nixpkgs.nixlore.dev> <555123.patch.3c20022a66f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555123#discussion_r3831886698
X-GitHub-Login: supermarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cliamp/package.nix b/pkgs/by-name/cl/cliamp/package.nix
> @@ -27,6 +27,12 @@ buildGoModule (finalAttrs: {
> [...]
>    vendorHash = "sha256-KYjP6qEINdSlcDSEMKxMwDfXzuQPAQSe4oZh+o4PrFs=";
>  
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.version=${finalAttrs.version}"
> +  ];
> +

You'll want to add a version check hook as well:

``` nix
  nativeInstallCheckInputs = [ versionCheckHook ];
```
