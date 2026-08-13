From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/krill: init
Date: Thu, 13 Aug 2026 14:15:09 +0000
Message-ID: <552258.rc3776130356@nixpkgs.nixlore.dev>
In-Reply-To: <552258.rc3775960411@nixpkgs.nixlore.dev>
References: <552258@nixpkgs.nixlore.dev> <552258.rc3775960411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552258#discussion_r3776130356
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/krill/package.nix b/pkgs/by-name/kr/krill/package.nix
> @@ -29,7 +33,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "--version";
> +
> +  passthru.tests = { inherit (nixosTests) krill; };
> +
>    meta = {
> +    mainProgram = "krillc";

Good call then
