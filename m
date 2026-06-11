From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.copilot-cmp: patch deprecated function call
Date: Thu, 11 Jun 2026 19:00:12 +0000
Message-ID: <530820.rc3398415196@nixpkgs.nixlore.dev>
In-Reply-To: <530820.patch.12b624cb0212@nixpkgs.nixlore.dev>
References: <530820@nixpkgs.nixlore.dev> <530820.patch.12b624cb0212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530820#discussion_r3398415196
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1014,6 +1014,7 @@ assertNoAdditions {
>  
>    copilot-cmp = super.copilot-cmp.overrideAttrs {
>      dependencies = [ self.copilot-lua ];
> +    patches = [ ./patches/copilot-cmp/fix-deprecated-function-call.patch ];

suggestion: No need to add a patch file to nixpkgs. We can just use `fetchpatch` with the URL for the upstream PR: https://patch-diff.githubusercontent.com/raw/zbirenbaum/copilot-cmp/pull/133.patch
