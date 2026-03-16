From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] swh: unbreak on `aarch64-darwin`
Date: Mon, 16 Mar 2026 00:45:43 +0000
Message-ID: <498641.rc2937662235@nixpkgs.nixlore.dev>
In-Reply-To: <498641.patch.d307b913e516@nixpkgs.nixlore.dev>
References: <498641@nixpkgs.nixlore.dev> <498641.patch.d307b913e516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498641#discussion_r2937662235
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/swh-scanner/default.nix b/pkgs/development/python-modules/swh-scanner/default.nix
> @@ -65,6 +66,13 @@ buildPythonPackage rec {
>      types-requests
>    ];
>  
> +  disabledTests = lib.optionals (stdenv.hostPlatform.isDarwin) [

```suggestion
  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
```
