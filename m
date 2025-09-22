From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.cvxpy: 1.7.2 -> 1.7.3
Date: Mon, 22 Sep 2025 23:52:06 +0000
Message-ID: <445310.rc2370660912@nixpkgs.nixlore.dev>
In-Reply-To: <445310.patch.a6ae5b67a6e5@nixpkgs.nixlore.dev>
References: <445310@nixpkgs.nixlore.dev> <445310.patch.a6ae5b67a6e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445310#discussion_r2370660912
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mim-solvers/package.nix b/pkgs/by-name/mi/mim-solvers/package.nix
> @@ -23,6 +24,12 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-1Mqu9Hfy65HUIOVG/gJBpSMlOwDWVcH+LrR8CaWz0BE=";
>    };
>  
> +  patches = lib.optionals pythonSupport [

```nix
  nativeCheckInputs = [ ctestCheckHook ];
  disabledTests = [ "py-test-clqr-osqp" ];
```
seems to work for me
