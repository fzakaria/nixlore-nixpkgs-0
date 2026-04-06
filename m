From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimdoc-language-server: init at 0.1.2
Date: Mon, 06 Apr 2026 15:46:22 +0000
Message-ID: <502264.rc3040290111@nixpkgs.nixlore.dev>
In-Reply-To: <502264.rc2973150780@nixpkgs.nixlore.dev>
References: <502264@nixpkgs.nixlore.dev> <502264.rc2973150780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502264#discussion_r3040290111
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vimdoc-language-server/package.nix b/pkgs/by-name/vi/vimdoc-language-server/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Language server for vim help files";
> +    homepage = "https://github.com/barrettruth/vimdoc-language-server";
> +    changelog = "https://github.com/barrettruth/vimdoc-language-server/releases/tag/v${finalAttrs.version}";

> overrideAttrs { src = ./.; }

We use finalAttrs.src.tag in over 8k files and overriding the fetcher completely is likely to break things. Using the tag like suggested is logical correct.
