From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zotero-mcp: init at 0.15.1
Date: Wed, 16 Sep 2026 13:24:25 +0000
Message-ID: <563759.rc4026531609@nixpkgs.nixlore.dev>
In-Reply-To: <563759.patch.5f4d21235925@nixpkgs.nixlore.dev>
References: <563759@nixpkgs.nixlore.dev> <563759.patch.5f4d21235925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563759#discussion_r4026531609
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zotero-mcp/package.nix b/pkgs/by-name/zo/zotero-mcp/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +  withScite ? true,
> +}:
> +
> +let
> +  # tiktoken lazily downloads the cl100k_base encoding on first use; pre-seed its
> +  # cache so the test suite is hermetic (the build sandbox has no network).
> +  cl100kCacheKey = "9b5ad71b2ce5302211f9c61530b329a4922fc6a4";
> +  tiktokenCl100k = fetchurl {

Please add a license notice. If I understand correctly, it should be MIT: [openai/tiktoken#92](https://github.com/openai/tiktoken/issues/92#issuecomment-1497875652)
