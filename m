From: "jakob1379" <jakob1379@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: add socat and bubblewrap to enable sandboxing
Date: Mon, 12 Jan 2026 16:21:16 +0000
Message-ID: <478676.rc2682988478@nixpkgs.nixlore.dev>
In-Reply-To: <478676.rc2682672738@nixpkgs.nixlore.dev>
References: <478676@nixpkgs.nixlore.dev> <478676.rc2682672738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478676#discussion_r2682988478
X-GitHub-Login: jakob1379
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-code/package.nix b/pkgs/by-name/cl/claude-code/package.nix
> @@ -23,6 +26,8 @@ buildNpmPackage (finalAttrs: {
>  
>    strictDeps = true;
>  
> +  nativeBuildInputs = [ makeWrapper ];
> +

in the `postInstall` it is used as `wrapProgram $out/bin/claude`. It provides the method as an alias.
