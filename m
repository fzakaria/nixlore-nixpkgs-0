From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages: transition from pytestFlagsArray (2nd round)
Date: Sun, 26 Apr 2026 18:24:09 +0000
Message-ID: <452102.rc3143930347@nixpkgs.nixlore.dev>
In-Reply-To: <452102.rc3143900848@nixpkgs.nixlore.dev>
References: <452102@nixpkgs.nixlore.dev> <452102.rc3143900848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452102#discussion_r3143930347
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/atopile/default.nix b/pkgs/development/python-modules/atopile/default.nix
> @@ -214,10 +214,13 @@ buildPythonPackage (finalAttrs: {
>      "test_muster_specific_targets_with_dependencies"
>    ];
>  
> -  # in order to use pytest marker, we need to use ppytestFlagsArray
> -  # using pytestFlags causes `ERROR: file or directory not found: slow`
> -  pytestFlagsArray = [
> -    "-m='not slow and not not_in_ci and not regression'"
> +  disabledTestMarks = [

Here it is: [Nixpkgs Reference Manual -- Using `pytestCheckHook`](https://nixos.org/manual/nixpkgs/stable/#using-pytestcheckhook).

I introduced them in in PR #386513 as a structural replacement of `pytestFlagsArray`.
