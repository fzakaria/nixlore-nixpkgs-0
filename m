From: "kpbaks" <kpbaks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimdoc-language-server: init at 0.1.2
Date: Mon, 23 Mar 2026 07:32:32 +0000
Message-ID: <502264.rc2973335102@nixpkgs.nixlore.dev>
In-Reply-To: <502264.rc2973150780@nixpkgs.nixlore.dev>
References: <502264@nixpkgs.nixlore.dev> <502264.rc2973150780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502264#discussion_r2973335102
X-GitHub-Login: kpbaks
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

I believe we prefer to repeat `${finalAttrs.version}` here in case someone use s`overrideAttrs { src = ./.; }` or similar to override the source, rendering the `finalAttrs.src.tag` undefined
