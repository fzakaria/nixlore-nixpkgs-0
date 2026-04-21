From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-llvm: disable __structuredAttrs on symlinkJoin
Date: Tue, 21 Apr 2026 11:42:27 +0000
Message-ID: <511852.rc3117152191@nixpkgs.nixlore.dev>
In-Reply-To: <511852.patch.1ed85a36e880@nixpkgs.nixlore.dev>
References: <511852@nixpkgs.nixlore.dev> <511852.patch.1ed85a36e880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511852#discussion_r3117152191
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-llvm/package.nix b/pkgs/by-name/in/intel-llvm/package.nix
> @@ -118,7 +118,8 @@ let
>        inherit (self.unwrapped) pname version meta;
>  
>        strictDeps = true;
> -      __structuredAttrs = true;
> +      # Currently broken for symlinkJoin, see https://github.com/nixos/nixpkgs/issues/510434

```suggestion
      # Currently broken for symlinkJoin, can be removed once the following
      # reaches branch master:
      # https://github.com/NixOS/nixpkgs/pull/510526
```
