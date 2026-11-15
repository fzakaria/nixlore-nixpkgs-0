From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.datalab-platform: 1.2.2 -> 1.4.1
Date: Sun, 15 Nov 2026 19:09:42 +0000
Message-ID: <586824.rc4579784114@nixpkgs.nixlore.dev>
In-Reply-To: <586824.patch.4843976adf07@nixpkgs.nixlore.dev>
References: <586824@nixpkgs.nixlore.dev> <586824.patch.4843976adf07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586824#discussion_r4579784114
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datalab-platform/default.nix b/pkgs/development/python-modules/datalab-platform/default.nix
> @@ -118,45 +131,59 @@ buildPythonPackage (finalAttrs: {
> [...]
> +  # full test suite takes ~20 minutes, moved to passthru.tests
>    pytestFlags = [
>      "--collect-only"
>    ];
>  
> +  passthru.tests.full = finalAttrs.finalPackage.overrideAttrs {
> +    pytestFlags = [ ];
> +  };

https://github.com/NixOS/nixpkgs/tree/master/pkgs#overrideattrs-and-overridepythonattrs

Use instead a `fullTestSuite` argument to control this, and use a `.override` in the `tests.full` attribute.
