From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code-bin: init at 2.0.1
Date: Tue, 30 Sep 2025 05:58:32 +0000
Message-ID: <447265.rc2389947314@nixpkgs.nixlore.dev>
In-Reply-To: <447265.patch.6ea57741517b@nixpkgs.nixlore.dev>
References: <447265@nixpkgs.nixlore.dev> <447265.patch.6ea57741517b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447265#discussion_r2389947314
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-code/package.nix b/pkgs/by-name/cl/claude-code/package.nix
> @@ -1,63 +1,102 @@
> [...]
>  }:
> -
> -buildNpmPackage (finalAttrs: {
> +let
> +  inherit (stdenvNoCC.hostPlatform) system;
> +  gcsBucket = "https://storage.googleapis.com/claude-code-dist-86c565f3-f756-42ad-8dfa-d59b1c096819/claude-code-releases";
> +  manifestFile = ./manifest.json;
> +  manifestContents = if lib.pathExists manifestFile then lib.importJSON manifestFile else { };

There's no need to actually test if the file exists... Unless there's a reason I don't see yet. When the file does not exist it will fail at the previous line in any case.
