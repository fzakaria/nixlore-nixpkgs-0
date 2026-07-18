From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] storebackup: rename from storeBackup, enable structuredAttrs & strictDeps
Date: Sat, 18 Jul 2026 15:18:41 +0000
Message-ID: <489653.rc3608620964@nixpkgs.nixlore.dev>
In-Reply-To: <489653.patch.e739993feadb@nixpkgs.nixlore.dev>
References: <489653@nixpkgs.nixlore.dev> <489653.patch.e739993feadb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489653#discussion_r3608620964
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/storebackup/package.nix b/pkgs/by-name/st/storebackup/package.nix
> @@ -66,6 +76,9 @@ stdenv.mkDerivation (finalAttrs: {
>      done
>  
>      patchShebangs $out
> +  '';
> +
> +  testPhase = ''

I assume this currently does not get run


```suggestion
  checkPhase = ''
```

please also `runHook` the pre and post phases
