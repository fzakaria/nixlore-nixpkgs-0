From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: switch builder to use extendMkDerivation pattern
Date: Sat, 10 Jan 2026 14:37:56 +0000
Message-ID: <478575.rc2678717551@nixpkgs.nixlore.dev>
In-Reply-To: <478575.patch.f55d624a637f@nixpkgs.nixlore.dev>
References: <478575@nixpkgs.nixlore.dev> <478575.patch.f55d624a637f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478575#discussion_r2678717551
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

Unless some of these are intended to be passed to mkDerivation, they should probably be listed _here_ in this function's `excludeDrvArgNames`.

Otherwise, if they are used by the baseBuilder, they probably shouldn't be declared args here; it's _usually_ cleaner if only one layer handles a specific arg.

---

This also makes me question: does the current structure (common builder -> calls platform base builder) make more sense than the alternative (platform builder -> calls common base builder)... What do you think?
