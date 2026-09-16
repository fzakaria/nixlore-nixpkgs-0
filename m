From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeroclaw: include zerocode terminal interface
Date: Wed, 16 Sep 2026 10:05:33 +0000
Message-ID: <563820.rc4024795722@nixpkgs.nixlore.dev>
In-Reply-To: <563820.patch.5d6eee547a59@nixpkgs.nixlore.dev>
References: <563820@nixpkgs.nixlore.dev> <563820.patch.5d6eee547a59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563820#discussion_r4024795722
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zeroclaw/package.nix b/pkgs/by-name/ze/zeroclaw/package.nix
> @@ -102,9 +102,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    doInstallCheck = true;
>    nativeInstallCheckInputs = [ versionCheckHook ];
> -  postInstallCheck = ''
> -    versionCheckProgram="$out/bin/zerocode" versionCheckHook
> -  '';
> +  versionCheckProgram = "${placeholder "out"}/bin/zerocode";

Do you think it would work with `zeroclaw` instead ?
