From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/krill: init
Date: Thu, 13 Aug 2026 15:32:49 +0000
Message-ID: <552258.rc3776735152@nixpkgs.nixlore.dev>
In-Reply-To: <552258.rc3775954540@nixpkgs.nixlore.dev>
References: <552258@nixpkgs.nixlore.dev> <552258.rc3775954540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552258#discussion_r3776735152
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/krill/package.nix b/pkgs/by-name/kr/krill/package.nix
> @@ -29,7 +33,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    # disable failing tests on darwin
>    doCheck = !stdenv.hostPlatform.isDarwin;
>  
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "--version";
> +
> +  passthru.tests = { inherit (nixosTests) krill; };

maybe its better to move this review to https://github.com/NixOS/nixpkgs/pull/551833

btw: https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+krill+is%3Aclosed++author%3Ar-ryantm
