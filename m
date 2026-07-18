From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] norgolith: 0.4.0 -> 1.3.1, norgolith-mcp: init at 1.1.0, norgolith-plugin-sdk: init at 1.1.1
Date: Sat, 18 Jul 2026 12:55:44 +0000
Message-ID: <543045.rc3608400303@nixpkgs.nixlore.dev>
In-Reply-To: <543045.patch.71d2424a685f@nixpkgs.nixlore.dev>
References: <543045@nixpkgs.nixlore.dev> <543045.patch.71d2424a685f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543045#discussion_r3608400303
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/norgolith/package.nix b/pkgs/by-name/no/norgolith/package.nix
> @@ -10,16 +10,16 @@
> [...]
>    src = fetchFromGitHub {
> -    owner = "NTBBloodbath";
> -    repo = "norgolith";
> -    tag = "v${finalAttrs.version}";
> -    hash = "sha256-K3Gg/8LKmxrHLzVUx4IF3nTxwl2PU7CrV5oZ8BwHo1U=";
> +    owner = "norgolith";
> +    repo = "core";
> +    tag = "${finalAttrs.pname}-v${finalAttrs.version}";

Using pname like that is an anti pattern as any change to pname will break the fetcher. Please revert to the planin string
