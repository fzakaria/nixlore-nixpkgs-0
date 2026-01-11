From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: switch builder to use extendMkDerivation pattern
Date: Sun, 11 Jan 2026 10:01:59 +0000
Message-ID: <478575.rc2679400665@nixpkgs.nixlore.dev>
In-Reply-To: <478575.rc2678717551@nixpkgs.nixlore.dev>
References: <478575@nixpkgs.nixlore.dev> <478575.rc2678717551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478575#discussion_r2679400665
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/builder/default.nix b/pkgs/applications/editors/jetbrains/builder/default.nix
> @@ -6,82 +6,63 @@
> [...]
> -  productShort ? product,
> -  meta,
> +lib.extendMkDerivation {
> +  constructDrv = mkJetBrainsProductCore;
>  
> -  libdbm,
> -  fsnotifier,
> +  extendDrvArgs =

`wmClass` was still in the args by accident, all others are used here. All in the `excludeDrvArgNames` passed to the base builder are used by the linux base builder.
