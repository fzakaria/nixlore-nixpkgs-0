From: "jakob1379" <jakob1379@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: add socat and bubblewrap to enable sandboxing
Date: Mon, 12 Jan 2026 16:27:11 +0000
Message-ID: <478676.rc2683010028@nixpkgs.nixlore.dev>
In-Reply-To: <478676.rc2678540457@nixpkgs.nixlore.dev>
References: <478676@nixpkgs.nixlore.dev> <478676.rc2678540457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478676#discussion_r2683010028
X-GitHub-Login: jakob1379
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-code/package.nix b/pkgs/by-name/cl/claude-code/package.nix
> @@ -34,7 +39,14 @@ buildNpmPackage (finalAttrs: {
> [...]
> -      --unset DEV
> +      --unset DEV \
> +      --unset DEV \
> +      --prefix PATH : ${
> +        lib.makeBinPath [
> +          socat
> +          bubblewrap
> +        ]

where is this code from?
