From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: switch builder to use extendMkDerivation pattern
Date: Sat, 10 Jan 2026 22:04:15 +0000
Message-ID: <478575.rc2679018909@nixpkgs.nixlore.dev>
In-Reply-To: <478575.rc2678717551@nixpkgs.nixlore.dev>
References: <478575@nixpkgs.nixlore.dev> <478575.rc2678717551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478575#discussion_r2679018909
X-GitHub-Login: MattSturgeon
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

In part, that's kinda my point. Are these args handled here, by the base builder, or both?

IMO, whichever function is _using_ the args should be the one that a) _declares_ the arg and b) decides whether to _propagate or exclude_ it from the call to its underlying builder.
