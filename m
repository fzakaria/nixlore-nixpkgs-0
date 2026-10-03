From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/doc-support: Add official styleguide rendered for documentation
Date: Sat, 03 Oct 2026 12:38:38 +0000
Message-ID: <567515.rc4173195895@nixpkgs.nixlore.dev>
In-Reply-To: <567515.patch.b28cf40e4803@nixpkgs.nixlore.dev>
References: <567515@nixpkgs.nixlore.dev> <567515.patch.b28cf40e4803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567515#discussion_r4173195895
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/doc-support/package.nix b/doc/doc-support/package.nix
> @@ -106,6 +107,7 @@ stdenvNoCC.mkDerivation (
>          ${documentation-highlighter}/loader.js
>  
>        cp -t out ./style.css ./anchor.min.js ./anchor-use.js
> +      ${pandoc}/bin/pandoc --include-in-header=${./style-guide-style.html} --include-before-body=${./header-styleguide.html} ${../styleguide.md}  > out/styleguide.html

This feels like a hack nixos-render-docs is our rendering tooling. Whats the reason to use pandoc?
