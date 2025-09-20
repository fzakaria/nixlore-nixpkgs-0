From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uradvd: 0-unstable-2025-08-16 -> r26-1e64364d
Date: Sat, 20 Sep 2025 08:57:10 +0000
Message-ID: <443901.rc2365546463@nixpkgs.nixlore.dev>
In-Reply-To: <443901.patch.1a5ffd7a5521@nixpkgs.nixlore.dev>
References: <443901@nixpkgs.nixlore.dev> <443901.patch.1a5ffd7a5521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443901#discussion_r2365546463
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ur/uradvd/package.nix b/pkgs/by-name/ur/uradvd/package.nix
> @@ -23,6 +31,12 @@ stdenv.mkDerivation {
>      runHook postInstall
>    '';
>  
> +  passthru.tests.version = testers.testVersion {
> +    package = uradvd;
> +    command = "uradvd --version";
> +    version = "uradvd ${finalAttrs.version}";
> +  };

Have you tried using `versionCheckHook` as proposed in https://github.com/NixOS/nixpkgs/pull/443901#issuecomment-3312157531?
If so, what was the issue?
