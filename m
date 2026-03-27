From: "MysteryBlokHed" <MysteryBlokHed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentxl: use generated code as src instead of repo
Date: Fri, 27 Mar 2026 04:30:17 +0000
Message-ID: <501157.rc2998904565@nixpkgs.nixlore.dev>
In-Reply-To: <501157.rc2995811393@nixpkgs.nixlore.dev>
References: <501157@nixpkgs.nixlore.dev> <501157.rc2995811393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501157#discussion_r2998904565
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opentxl/package.nix b/pkgs/by-name/op/opentxl/package.nix
> @@ -2,44 +2,38 @@
> [...]
>  
> -  src = fetchFromGitHub {
> -    owner = "CordyJ";
> -    repo = "OpenTxl";
> -    tag = "v${finalAttrs.version}";
> -    hash = "sha256-Gh0OEZ5pGhbxDIKYuBLdzUV7Ezn+7elm146ccpJ5bn8=";
> +  # The code generation part of the upstream build system relies on an x86-only binary,
> +  # so the generated code is fetched from the GitHub release instead

I also made a post on the discourse a couple of weeks ago to see if anyone had a better idea, and the only reply I got suggested to fetch the generated code from the releases: <https://discourse.nixos.org/t/how-to-handle-an-x86-only-code-generation-tool-for-a-cross-platform-package-in-nixpkgs/76216>
