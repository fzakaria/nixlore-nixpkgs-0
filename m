From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.nibabel: cleanup, fix on darwin
Date: Thu, 15 Jan 2026 09:11:12 +0000
Message-ID: <480291.rc2693559298@nixpkgs.nixlore.dev>
In-Reply-To: <480291.rc2693548746@nixpkgs.nixlore.dev>
References: <480291@nixpkgs.nixlore.dev> <480291.rc2693548746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480291#discussion_r2693559298
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nibabel/default.nix b/pkgs/development/python-modules/nibabel/default.nix
> @@ -53,19 +61,20 @@ buildPythonPackage (finalAttrs: {
>    ++ lib.optionals (pythonOlder "3.12") [ importlib-resources ]
>    ++ lib.optionals (pythonOlder "3.13") [ typing-extensions ];
>  
> -  optional-dependencies = rec {
> -    all = dicom ++ dicomfs ++ minc2 ++ spm ++ zstd;
> +  optional-dependencies = lib.fix (self: {

I can't remember who encouraged me to use it. I think that it is part of the more general motivation to avoid `rec`.
