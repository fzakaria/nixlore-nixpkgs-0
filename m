From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.pydicom: add missing pydicom[pixeldata] optdepends
Date: Fri, 31 Oct 2025 14:59:08 +0000
Message-ID: <457143.rc2481712692@nixpkgs.nixlore.dev>
In-Reply-To: <457143.rc2480206998@nixpkgs.nixlore.dev>
References: <457143@nixpkgs.nixlore.dev> <457143.rc2480206998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457143#discussion_r2481712692
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydicom/default.nix b/pkgs/development/python-modules/pydicom/default.nix
> @@ -61,6 +64,12 @@ buildPythonPackage rec {
>  
>    passthru.pydicom-data = test_data;
>  
> +  doCheck = false; # passthru.tests used instead
> +
> +  passthru.tests = pydicom.overridePythonAttrs (_: {
> +    doCheck = true;
> +  });

Done.
