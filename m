From: "agustinmista" <agustinmista@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.copilot-cmp: patch deprecated function call
Date: Thu, 11 Jun 2026 21:06:05 +0000
Message-ID: <530820.rc3399177746@nixpkgs.nixlore.dev>
In-Reply-To: <530820.rc3398415196@nixpkgs.nixlore.dev>
References: <530820@nixpkgs.nixlore.dev> <530820.rc3398415196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530820#discussion_r3399177746
X-GitHub-Login: agustinmista
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1014,6 +1014,7 @@ assertNoAdditions {
>  
>    copilot-cmp = super.copilot-cmp.overrideAttrs {
>      dependencies = [ self.copilot-lua ];
> +    patches = [ ./patches/copilot-cmp/fix-deprecated-function-call.patch ];

Hey folks! Thanks for the quick review.

> suggestion: No need to add a patch file to nixpkgs. We can just use fetchpatch with the URL for the upstream PR 

Sounds good. TBH, I also considered using `substituteInPlace` for such a small change, but I don't have a strong preference -- I just want the warning gone :sweat_smile: 

I am now using `fetchpatch` pointing to a permanent URL to the patch.
