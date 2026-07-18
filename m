From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] storebackup: rename from storeBackup, enable structuredAttrs & strictDeps
Date: Sat, 18 Jul 2026 15:19:16 +0000
Message-ID: <489653.rc3608622565@nixpkgs.nixlore.dev>
In-Reply-To: <489653.patch.e739993feadb@nixpkgs.nixlore.dev>
References: <489653@nixpkgs.nixlore.dev> <489653.patch.e739993feadb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489653#discussion_r3608622565
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/storebackup/package.nix b/pkgs/by-name/st/storebackup/package.nix
> @@ -50,11 +59,12 @@ stdenv.mkDerivation (finalAttrs: {
>      mv * $out
>      mv $out/_ATTENTION_ $out/doc
>      mv $out/{correct.sh,cron-storebackup} $out/scripts
> +  '';
>  
> +  fixupPhase = ''

```suggestion
  postFixup = ''
```

avoids having to `runHook` the pre and post hooks
