From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semtools: init at 1.2.0
Date: Wed, 03 Sep 2025 15:41:00 +0000
Message-ID: <439804.rc2319379264@nixpkgs.nixlore.dev>
In-Reply-To: <439804.patch.fcea3563e6d7@nixpkgs.nixlore.dev>
References: <439804@nixpkgs.nixlore.dev> <439804.patch.fcea3563e6d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439804#discussion_r2319379264
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/semtools/package.nix b/pkgs/by-name/se/semtools/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Semantic search and document parsing tools for the command line";
> +    homepage = "https://github.com/run-llama/semtools";
> +    changelog = "https://github.com/run-llama/semtools/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.all;

Pretty sure `buildRustPackage` already sets `meta.platforms` according to rustc/cargo coverage across the various platforms. `lib.platforms.all` is technically a superset so it should not be set IMO.
