From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: switch builder to use extendMkDerivation pattern
Date: Sat, 10 Jan 2026 19:33:18 +0000
Message-ID: <478575.rc2678923356@nixpkgs.nixlore.dev>
In-Reply-To: <478575.rc2678713509@nixpkgs.nixlore.dev>
References: <478575@nixpkgs.nixlore.dev> <478575.rc2678713509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478575#discussion_r2678923356
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/builder/default.nix b/pkgs/applications/editors/jetbrains/builder/default.nix
> @@ -6,82 +6,63 @@
> [...]
> -  version,
> -  buildNumber,
> -  wmClass,
> -  product,
> -  productShort ? product,
> -  meta,
> +lib.extendMkDerivation {
> +  constructDrv = mkJetBrainsProductCore;

Yeah I thought about that, wasn't sure because of readability but I agree, though I'm not sure I like the let binding here, I might keep it up top.
