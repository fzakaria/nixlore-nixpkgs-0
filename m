From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcluster: add shell completion files
Date: Mon, 13 Jul 2026 21:30:48 +0000
Message-ID: <501416.rc3574288360@nixpkgs.nixlore.dev>
In-Reply-To: <501416.patch.2a75d0d8f312@nixpkgs.nixlore.dev>
References: <501416@nixpkgs.nixlore.dev> <501416.patch.2a75d0d8f312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501416#discussion_r3574288360
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vc/vcluster/package.nix b/pkgs/by-name/vc/vcluster/package.nix
> @@ -41,9 +49,16 @@ buildGoModule (finalAttrs: {
>      runHook postInstall
>    '';
>  
> +  postInstall = ''

```suggestion
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
```

required for cross compilation to function
