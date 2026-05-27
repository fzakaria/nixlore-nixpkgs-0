From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] zellijPlugins: add more plugins
Date: Wed, 27 May 2026 20:33:48 +0000
Message-ID: <524984.rc3313678514@nixpkgs.nixlore.dev>
In-Reply-To: <524984@nixpkgs.nixlore.dev>
References: <524984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524984#discussion_r3313678514
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zellij/plugins/rust/jump-list.nix b/pkgs/by-name/ze/zellij/plugins/rust/jump-list.nix
> @@ -0,0 +1,25 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "zellij-jump-list";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "blank2121";
> +    repo = "zellij-jump-list";
> +    tag = "Latest"; # why?

> #why

Good question, I think we should rather just pin a `rev`, since this FOD will break when upstream forcepushes the tag, which I imagine they would, since this looks like a docker label 😅
